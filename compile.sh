#!/usr/bin/bash

echo 'compile'
clang -S -emit-llvm -O3 helloworld.c

llc helloworld.ll
clang helloworld.s -no-pie -o helloworld
./helloworld
