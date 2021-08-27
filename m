From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] haxe: build musl executables
Date: Fri, 27 Aug 2021 10:42:53 +0000
Message-ID: <135894.patch.bc573f7db5cb@nixpkgs.nixlore.dev>
In-Reply-To: <135894@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894/commits/bc573f7db5cb8568596bcd8bd45072da28d0d49a
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/haxe/default.nix |  2 +-
 pkgs/test/haxe/default.nix                  | 10 ++++++++--
 pkgs/top-level/haxe-packages.nix            | 14 ++++++++++----
 pkgs/top-level/stage.nix                    |  3 ++-
 4 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
index 89afd1bc8275..e5d84b9562aa 100644
--- a/pkgs/development/compilers/haxe/default.nix
+++ b/pkgs/development/compilers/haxe/default.nix
@@ -65,7 +65,7 @@ let
         # make wrappers which provide a temporary HAXELIB_PATH with symlinks to multiple repositories HAXELIB_PATH may point to
         for name in haxe haxelib; do
         cat > $out/bin/$name <<EOF
-        #!{bash}/bin/bash
+        #!bash
 
         if [[ "\$HAXELIB_PATH" =~ : ]]; then
           NEW_HAXELIB_PATH="\$(${coreutils}/bin/mktemp -d)"
diff --git a/pkgs/test/haxe/default.nix b/pkgs/test/haxe/default.nix
index c673b8de4448..3ae7a6ed8002 100644
--- a/pkgs/test/haxe/default.nix
+++ b/pkgs/test/haxe/default.nix
@@ -1,6 +1,9 @@
 { lib, stdenv, fetchFromGitHub
 , neko
 , nodejs
+, pkgsi686Linux
+, pkgsStatic
+, pkgsMusl
 , llvmPackages
 , python2, python3
 , lua52Packages, lua53Packages, luajitPackages
@@ -89,8 +92,11 @@ let
         installCheckPhase = "${placeholder "out"}/Main";
       })
     {
-      cpp   = { stdenv = stdenv; };
-      clang = { stdenv = llvmPackages.stdenv; };
+      cpp        = { stdenv = stdenv; };
+      cpp-32     = { stdenv = pkgsi686Linux.stdenv; };
+      cpp-static = { stdenv = pkgsStatic.stdenv; };
+      cpp-musl   = { stdenv = pkgsMusl.stdenv; };
+      cpp-clang  = { stdenv = llvmPackages.stdenv; };
     }
   ) // (
     lib.mapAttrs (name: {php}:
diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 9b76d7141cae..7f4f2764e11b 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -28,12 +28,13 @@ let
       ...
     } @ attrs:
       stdenv.mkDerivation (attrs // {
-        name = "${libname}-${version}";
+        pname = libname;
+        inherit version;
 
         buildInputs = (attrs.buildInputs or []) ++ [ haxe neko ]; # for setup-hook.sh to work
         src = fetchzip rec {
           name = "${libname}-${version}";
-          url = "http://lib.haxe.org/files/3.0/${withCommas name}.zip";
+          url = "https://lib.haxe.org/files/3.0/${withCommas name}.zip";
           inherit sha256;
           stripRoot = false;
         };
@@ -52,7 +53,7 @@ let
         '';
 
         meta = {
-          homepage = "http://lib.haxe.org/p/${libname}";
+          homepage = "https://lib.haxe.org/p/${libname}";
           license = lib.licenses.bsd2;
           platforms = lib.platforms.all;
           description = throw "please write meta.description";
@@ -66,6 +67,11 @@ let
       version = "4.2.1";
       sha256 = "10ijb8wiflh46bg30gihg7fyxpcf26gibifmq5ylx0fam4r51lhp";
       postFixup = ''
+        # <xlocale> is not available on both glibc and musl, but it looks that there is no __MUSL__ to detect it
+        substituteInPlace ${placeholder "out"}/lib/haxe/${withCommas libname}/${withCommas version}/src/hx/libs/std/Sys.cpp --replace \
+          '&& !defined(__GLIBC__)' \
+          '&& 0'
+
         for f in ${placeholder "out"}/lib/haxe/${withCommas libname}/${withCommas version}/{,project/libs/nekoapi/}bin/Linux{,64}/*; do
           chmod +w "$f"
           patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker)  "$f" || true
@@ -100,7 +106,7 @@ let
       };
       installPhase = installLibHaxe { libname = pname; inherit version; };
       meta = {
-        homepage = "http://lib.haxe.org/p/${pname}";
+        homepage = "https://lib.haxe.org/p/${pname}";
         platforms = lib.platforms.all;
         description = "Extern definitions for node.js ${version}";
       };
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index b01ef584d206..49fae0fd17e2 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -237,7 +237,8 @@ let
       })] ++ overlays;
       crossOverlays = [ (import ./static.nix) ];
     } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      crossSystem = {
+      ${if stdenv.hostPlatform == stdenv.buildPlatform
+        then "localSystem" else "crossSystem"} = {
         isStatic = true;
         parsed = stdenv.hostPlatform.parsed // {
           abi = {
