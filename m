From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsvm: 3.25 -> 3.31
Date: Thu, 16 Mar 2023 03:03:13 +0000
Message-ID: <221325.c1471215001@nixpkgs.nixlore.dev>
In-Reply-To: <221325@nixpkgs.nixlore.dev>
References: <221325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221325#issuecomment-1471215001
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 221325` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- libsvm
- saga

Build failed on darwin aarch64 due to missing OpenMP header file:
```
error: builder for '/nix/store/04vv0fm24gyas8s7yali3f3srrksmdrh-libsvm-3.31.drv' failed with exit code 2;
       last 10 log lines:
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/ncw57j62jmhsi8l019anl1k8a13g0ykw-bash-5.2-p15/bin/bash lib all
       > clang++ -Wall -Wconversion -O3 -fPIC -fopenmp -c svm.cpp
       > svm.cpp:12:10: fatal error: 'omp.h' file not found
       > #include <omp.h>
       >          ^~~~~~~
       > 1 error generated.
       > make: *** [Makefile:26: svm.o] Error 1
       For full logs, run 'nix log /nix/store/04vv0fm24gyas8s7yali3f3srrksmdrh-libsvm-3.31.drv'.
```
