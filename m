From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake config for pytorch seems to be broken
Date: Fri, 30 Oct 2020 21:02:07 +0000
Message-ID: <102146.c719797740@nixpkgs.nixlore.dev>
In-Reply-To: <102146@nixpkgs.nixlore.dev>
References: <102146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102146#issuecomment-719797740
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this answer. Indeed, it works with : 
```diff
diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index 4635f813c3a..dbcc89b83d1 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -106,12 +106,6 @@ in buildPythonPackage rec {
 
   disabled = !isPy3k;
 
-  outputs = [
-    "out"   # output standard python package
-    "dev"   # output libtorch headers
-    "lib"   # output libtorch libraries
-  ];
-
   src = fetchFromGitHub {
     owner  = "pytorch";
     repo   = "pytorch";
@@ -244,12 +238,9 @@ in buildPythonPackage rec {
     ])
   ];
   postInstall = ''
-    mkdir $dev
-    cp -r $out/${python.sitePackages}/torch/include $dev/include
-    cp -r $out/${python.sitePackages}/torch/share   $dev/share
-
-    mkdir $lib
-    cp -r $out/${python.sitePackages}/torch/lib     $lib/lib
+    cp -r $out/${python.sitePackages}/torch/include $out
+    cp -r $out/${python.sitePackages}/torch/share   $out
+    cp -r $out/${python.sitePackages}/torch/lib     $out
   '';
 
   postFixup = stdenv.lib.optionalString stdenv.isDarwin ''
```

```
$ cmake -S . -B build
-- The C compiler identification is GNU 9.3.0
-- The CXX compiler identification is GNU 9.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/8madhhcxhxlf0rrc5hdsk65l206r3cc6-gcc-wrapper-9.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/8madhhcxhxlf0rrc5hdsk65l206r3cc6-gcc-wrapper-9.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE  
-- Found Torch: /nix/store/m11gzgmfs18zgxfmk3wmghphy071psxa-python3.8-pytorch-1.6.0/lib/libtorch.so  
-- Configuring done
-- Generating done
-- Build files have been written to: /home/jd/depots/github/juliendehos/we-ve-got-a-problem/20201030-nixpkgs-pytorch/build

$ cmake --build build/
Scanning dependencies of target myapp
[ 50%] Building CXX object CMakeFiles/myapp.dir/main.cpp.o
[100%] Linking CXX executable myapp
[100%] Built target myapp
```
