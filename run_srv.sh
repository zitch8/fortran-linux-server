#!/bin/bash

set -e
echo "Starting SSH server..."
sudo systemctl start ssh

echo "Compiling Fortran code..."
gfortran -O2 $SOURCE_FILE -o sim

mkdir -p sim_results

echo "Running simulation..."

./sim
