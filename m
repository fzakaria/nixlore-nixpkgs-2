From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging] gfortran: default to same gcc version as stdenv
Date: Mon, 02 May 2022 21:32:20 +0000
Message-ID: <148539.c1115390799@nixpkgs.nixlore.dev>
In-Reply-To: <148539@nixpkgs.nixlore.dev>
References: <148539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148539#issuecomment-1115390799
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this broke cross-compilation with gfortran.

I'm building gfortran with this:

`nix build .#pkgsCross.aarch64-multiplatform.buildPackages.gfortran`

When I try to execute it, it says this: 

```
./result/bin/aarch64-unknown-linux-gnu-gfortran: line 210: /nix/store/y8yb50h4vba4bngybkd64sgm5kab8sn3-gfortran-11.2.0/bin/aarch64-unknown-linux-gnu-gfortran: No such file or directory
```

When I look into the ` /nix/store/y8yb50h4vba4bngybkd64sgm5kab8sn3-gfortran-11.2.0/bin/` directory, I see this:

```
total 36852
lrwxrwxrwx 1 root root        3 Jan  1  1970 c++ -> g++
-r-xr-xr-x 1 root root  1226088 Jan  1  1970 cpp
-r-xr-xr-x 1 root root  1230184 Jan  1  1970 g++
-r-xr-xr-x 1 root root  1226088 Jan  1  1970 gcc
-r-xr-xr-x 1 root root    34792 Jan  1  1970 gcc-ar
-r-xr-xr-x 1 root root    34792 Jan  1  1970 gcc-nm
-r-xr-xr-x 1 root root    34792 Jan  1  1970 gcc-ranlib
-r-xr-xr-x 1 root root   715472 Jan  1  1970 gcov
-r-xr-xr-x 1 root root   563912 Jan  1  1970 gcov-dump
-r-xr-xr-x 1 root root   584392 Jan  1  1970 gcov-tool
-r-xr-xr-x 1 root root  1230184 Jan  1  1970 gfortran
-r-xr-xr-x 1 root root 29489536 Jan  1  1970 lto-dump
lrwxrwxrwx 1 root root        3 Jan  1  1970 x86_64-unknown-linux-gnu-c++ -> g++
lrwxrwxrwx 1 root root        3 Jan  1  1970 x86_64-unknown-linux-gnu-g++ -> g++
lrwxrwxrwx 1 root root        3 Jan  1  1970 x86_64-unknown-linux-gnu-gcc -> gcc
lrwxrwxrwx 1 root root        3 Jan  1  1970 x86_64-unknown-linux-gnu-gcc-11.2.0 -> gcc
-r-xr-xr-x 1 root root    34792 Jan  1  1970 x86_64-unknown-linux-gnu-gcc-ar
-r-xr-xr-x 1 root root    34792 Jan  1  1970 x86_64-unknown-linux-gnu-gcc-nm
-r-xr-xr-x 1 root root    34792 Jan  1  1970 x86_64-unknown-linux-gnu-gcc-ranlib
-r-xr-xr-x 1 root root  1230184 Jan  1  1970 x86_64-unknown-linux-gnu-gfortran
```

I didn't expect the cross-compiler for gfortran to refer to the native/x86_64 compiler.

Maybe related to https://github.com/NixOS/nixpkgs/issues/132651?
