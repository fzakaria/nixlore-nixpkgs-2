From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Merge wrapClangMulti into wrapCCMulti
Date: Sat, 02 Apr 2022 16:31:39 +0000
Message-ID: <166947.patch.db6c1619d827@nixpkgs.nixlore.dev>
In-Reply-To: <166947@nixpkgs.nixlore.dev>
References: <166947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166947/commits/db6c1619d827b9aa4b4065831c165002c25a894c
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep wrapClangMulti, created wrapGCCMulti and make wrapCCMulti act as a wrapper

Drop use of gcc sysroot for Clang multi hence uniforming the wrapping process of both GCC and Clang with multilib support

targetPlatFrom -> targetPlatform

Drop invalid arguments for Clang when overriding CC

Avoid infinite recursion

Remove multi.nix

Do not override cc when wrapping Clang and set gccForLibs

Default isClang to false due to gcc missing the attribute

Fix whitespace

Fix whitespace

Futher dedup and trying to fix clangMulti

Don't build gcc multi for clang multi

Expose lib64 and lib separately in sysroot

(cherry picked from commit 599cd79b99c0e30dce34f37c46bfd0bcb98a53ea)

Rename to better reflect reality

Clang gets confused by glibc_multi, sadly

Tweak name

Inherit gccForLibs instead of redefining it once more. Link glibc_multi includes into combined gcc installation.

Fix whitespace

Inherit glibc_multi

Back out of some htings

Two variations on glibc_multi

TEMP
---
 .../compilers/llvm/multi-gcc-libs.nix         | 26 +++++++
 pkgs/development/compilers/llvm/multi.nix     | 52 -------------
 pkgs/development/libraries/glibc/multi.nix    | 22 ++++--
 pkgs/top-level/all-packages.nix               | 76 +++++++++++--------
 4 files changed, 87 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/multi-gcc-libs.nix
 delete mode 100644 pkgs/development/compilers/llvm/multi.nix

diff --git a/pkgs/development/compilers/llvm/multi-gcc-libs.nix b/pkgs/development/compilers/llvm/multi-gcc-libs.nix
new file mode 100644
index 000000000000..70b31518d53c
--- /dev/null
+++ b/pkgs/development/compilers/llvm/multi-gcc-libs.nix
@@ -0,0 +1,26 @@
+{ runCommand
+, gcc64
+, gcc32
+}:
+
+let
+  combine = basegcc: runCommand "combine-gcc-libc" {} ''
+    mkdir -p $out
+    cp -r ${basegcc.cc}/lib $out/lib
+
+    chmod u+rw -R $out/lib
+    cp -r ${basegcc.libc}/lib/* $(ls -d $out/lib/gcc/*/*)
+  '';
+
+  combine-gcc-libc = runCommand "gcc-multi-libs" {
+    passthru = {
+      inherit (gcc64) version;
+      lib = combine-gcc-libc;
+    };
+  } ''
+    mkdir -p $out/lib{,64}/gcc
+    ln -s ${combine gcc64}/lib/gcc/* $out/lib64/gcc/
+    ln -s ${combine gcc32}/lib/gcc/* $out/lib/gcc/
+  '';
+
+in combine-gcc-libc
diff --git a/pkgs/development/compilers/llvm/multi.nix b/pkgs/development/compilers/llvm/multi.nix
deleted file mode 100644
index ecea5d440378..000000000000
--- a/pkgs/development/compilers/llvm/multi.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ runCommand,
-clang,
-gcc64,
-gcc32,
-glibc_multi
-}:
-
-let
-  combine = basegcc: runCommand "combine-gcc-libc" {} ''
-    mkdir -p $out
-    cp -r ${basegcc.cc}/lib $out/lib
-
-    chmod u+rw -R $out/lib
-    cp -r ${basegcc.libc}/lib/* $(ls -d $out/lib/gcc/*/*)
-  '';
-  gcc_multi_sysroot = runCommand "gcc-multi-sysroot" {
-    passthru = {
-      inherit (gcc64) version;
-      lib = gcc_multi_sysroot;
-    };
-  } ''
-    mkdir -p $out/lib{,64}/gcc
-
-    ln -s ${combine gcc64}/lib/gcc/* $out/lib64/gcc/
-    ln -s ${combine gcc32}/lib/gcc/* $out/lib/gcc/
-    # XXX: This shouldn't be needed, clang just doesn't look for "i686-unknown"
-    ln -s $out/lib/gcc/i686-unknown-linux-gnu $out/lib/gcc/i686-pc-linux-gnu
-
-
-    # includes
-    ln -s ${glibc_multi.dev}/include $out/
-
-    # dynamic linkers
-    mkdir -p $out/lib/32
-    ln -s ${glibc_multi.out}/lib/ld-linux* $out/lib
-    ln -s ${glibc_multi.out}/lib/32/ld-linux* $out/lib/32/
-  '';
-
-  clangMulti = clang.override {
-    # Only used for providing expected structure re:dynamic linkers, AFAIK Most
-    # of the magic is done by setting the --gcc-toolchain option via
-    # `gccForLibs`.
-    libc = gcc_multi_sysroot;
-
-    bintools = clang.bintools.override {
-      libc = gcc_multi_sysroot;
-    };
-
-    gccForLibs = gcc_multi_sysroot;
-  };
-
-in clangMulti
diff --git a/pkgs/development/libraries/glibc/multi.nix b/pkgs/development/libraries/glibc/multi.nix
index 5d3626b95cc0..466d178210eb 100644
--- a/pkgs/development/libraries/glibc/multi.nix
+++ b/pkgs/development/libraries/glibc/multi.nix
@@ -1,4 +1,5 @@
-{ runCommand, glibc, glibc32
+{ lib, runCommand, glibc, glibc32
+, variant # clang or gcc
 }:
 
 let
@@ -7,11 +8,20 @@ let
 in
 runCommand "${nameVersion.name}-multi-${nameVersion.version}"
   { outputs = [ "bin" "dev" "out"]; } # TODO: no static version here (yet)
-  ''
+  (''
     mkdir -p "$out/lib"
-    ln -s '${glibc64.out}'/lib/* "$out/lib"
-    ln -s '${glibc32.out}/lib' "$out/lib/32"
-    ln -s lib "$out/lib64"
+
+  '' + {
+    "gcc" = ''
+      ln -s '${glibc64.out}'/lib/* "$out/lib"
+      ln -s '${glibc32.out}/lib' "$out/lib/32"
+      ln -s lib "$out/lib64"
+    '';
+    "clang" = ''
+      ln -s '${glibc64.out}/lib' "$out/lib/x86_64-unknown-linux-gnu"
+      ln -s '${glibc32.out}/lib' "$out/lib/i686-unknown-linux-gnu"
+    '';
+  }.${variant} + ''
 
     # fixing ldd RLTDLIST
     mkdir -p "$bin/bin"
@@ -25,4 +35,4 @@ runCommand "${nameVersion.name}-multi-${nameVersion.version}"
     cp -rs '${glibc32.dev}'/include "$dev/"
     chmod +w -R "$dev"
     cp -rsf '${glibc64.dev}'/include "$dev/"
-  ''
+  '')
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 798747dbb8fe..65fac823e689 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12206,39 +12206,47 @@ with pkgs;
   fastStdenv = overrideCC gccStdenv (wrapNonDeterministicGcc gccStdenv buildPackages.gcc10);
 
   wrapCCMulti = cc:
-    if stdenv.targetPlatform.system == "x86_64-linux" then let
-      # Binutils with glibc multi
-      bintools = cc.bintools.override {
-        libc = glibc_multi;
-      };
-    in lowPrio (wrapCCWith {
-      cc = cc.cc.override {
-        stdenv = overrideCC stdenv (wrapCCWith {
-          cc = cc.cc;
-          inherit bintools;
-          libc = glibc_multi;
+    if stdenv.targetPlatform.system != "x86_64-linux" then
+      throw "Multilib ${cc.name} not supported for ‘${stdenv.targetPlatform.system}’"
+    else
+      let
+        gccForLibs = callPackage ../development/compilers/llvm/multi-gcc-libs.nix {
+          gcc32 = pkgsi686Linux.gcc;
+          gcc64 = pkgs.gcc;
+        };
+        libc =
+          /**/ if cc.isGNU   or false then glibc_multi_gcc
+          else if cc.isClang or false then glibc_multi_clang
+          else throw "unknown C compiler, cannot make multilib wrapper";
+        bintoolsMulti = cc.bintools.override {
+          inherit libc;
+        };
+      in
+        lowPrio (wrapCCWith {
+          inherit libc gccForLibs;
+
+          bintools = bintoolsMulti;
+          cc =
+            if cc.isGNU or false
+            then
+              cc.cc.override (ccOld: {
+                stdenv = overrideCC ccOld.stdenv
+                  (ccOld.stdenv.cc.override {
+                    bintools = bintoolsMulti;
+                    inherit libc;
+                  });
+                profiledCompiler = false;
+                enableMultilib = true;
+              })
+            else cc.cc;
+          extraBuildCommands = ''
+            echo "dontMoveLib64=1" >> $out/nix-support/setup-hook
+          '';
         });
-        profiledCompiler = false;
-        enableMultilib = true;
-      };
-      libc = glibc_multi;
-      inherit bintools;
-      extraBuildCommands = ''
-        echo "dontMoveLib64=1" >> $out/nix-support/setup-hook
-      '';
-  }) else throw "Multilib ${cc.name} not supported for ‘${stdenv.targetPlatform.system}’";
-
-  wrapClangMulti = clang:
-    if stdenv.targetPlatform.system == "x86_64-linux" then
-      callPackage ../development/compilers/llvm/multi.nix {
-        inherit clang;
-        gcc32 = pkgsi686Linux.gcc;
-        gcc64 = pkgs.gcc;
-      }
-    else throw "Multilib ${clang.cc.name} not supported for '${stdenv.targetPlatform.system}'";
+
 
   gcc_multi = wrapCCMulti gcc;
-  clang_multi = wrapClangMulti clang;
+  clang_multi = wrapCCMulti clang;
 
   gccMultiStdenv = overrideCC stdenv buildPackages.gcc_multi;
   clangMultiStdenv = overrideCC stdenv buildPackages.clang_multi;
@@ -17100,8 +17108,14 @@ with pkgs;
 
   glibcInfo = callPackage ../development/libraries/glibc/info.nix { };
 
-  glibc_multi = callPackage ../development/libraries/glibc/multi.nix {
+  glibc_multi_gcc = callPackage ../development/libraries/glibc/multi.nix {
+    glibc32 = pkgsi686Linux.glibc;
+    variant = "gcc";
+  };
+
+  glibc_multi_clang = callPackage ../development/libraries/glibc/multi.nix {
     glibc32 = pkgsi686Linux.glibc;
+    variant = "clang";
   };
 
   glm = callPackage ../development/libraries/glm { };
