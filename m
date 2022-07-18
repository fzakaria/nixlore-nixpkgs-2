From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinycc: unstable-2022-07-15 -> 0.9.27+date=2022-05-26
Date: Mon, 18 Jul 2022 17:48:02 +0000
Message-ID: <181990.patch.8eedd6f46b5e@nixpkgs.nixlore.dev>
In-Reply-To: <181990@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990/commits/8eedd6f46b5e663c2e73d0354c60b4701f5210c5
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repoOrCz is having issues so we can't fetch that commit
Moved to the latest commit we can reliably fetch from the GH mirror
---
 pkgs/development/compilers/tinycc/default.nix | 50 ++++++++-----------
 1 file changed, 21 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
index 97a86a3fa783..d6ccc03bd32b 100644
--- a/pkgs/development/compilers/tinycc/default.nix
+++ b/pkgs/development/compilers/tinycc/default.nix
@@ -1,8 +1,6 @@
 { lib
 , stdenv
-, fetchFromRepoOrCz
-, copyPkgconfigItems
-, makePkgconfigItem
+, fetchFromGitHub
 , perl
 , texinfo
 , which
@@ -10,41 +8,24 @@
 
 stdenv.mkDerivation rec {
   pname = "tcc";
-  version = "unstable-2022-07-15";
+  version = "0.9.27+date=2022-05-26";
+  # clang ld requires a 32-bit x.y.z version number
+  cleanVersion = builtins.elemAt (lib.splitString "+" version) 0;
 
-  src = fetchFromRepoOrCz {
+  # move back to fetchFromRepoOrCz if they resolve their hosting/networking issues
+  src = fetchFromGitHub {
+    owner = "tinycc";
     repo = "tinycc";
-    rev = "af1abf1f45d45b34f0b02437f559f4dfdba7d23c";
-    hash = "sha256-jY0P2GErmo//YBaz6u4/jj/voOE3C2JaIDRmo0orXN8=";
+    rev = "afc136262e93ae85fb3643005b36dbfc30d99c42";
+    hash = "sha256-1XXVyvtBzSxlNn0wPYfKYAPkJqb1wx2IHIm2snnfUrM=";
   };
 
   nativeBuildInputs = [
-    copyPkgconfigItems
     perl
     texinfo
     which
   ];
 
-  pkgconfigItems = [
-    (makePkgconfigItem rec {
-      name = "libtcc";
-      inherit version;
-      cflags = [ "-I${variables.includedir}" ];
-      libs = [
-        "-L${variables.libdir}"
-        "-Wl,--rpath ${variables.libdir}"
-        "-ltcc"
-        "-ldl"
-      ];
-      variables = rec {
-        prefix = "${placeholder "out"}";
-        includedir = "${prefix}/include";
-        libdir = "${prefix}/lib";
-      };
-      description = "Tiny C compiler backend";
-    })
-  ];
-
   postPatch = ''
     patchShebangs texi2pod.pl
   '';
@@ -62,10 +43,21 @@ stdenv.mkDerivation rec {
   ];
 
   preConfigure = ''
-    echo ${version} > VERSION
+    echo ${cleanVersion} > VERSION
     configureFlagsArray+=("--elfinterp=$(< $NIX_CC/nix-support/dynamic-linker)")
   '';
 
+  postFixup = ''
+    cat >libtcc.pc <<EOF
+    Name: libtcc
+    Description: Tiny C compiler backend
+    Version: ${cleanVersion}
+    Libs: -L$out/lib -Wl,--rpath $out/lib -ltcc -ldl
+    Cflags: -I$out/include
+    EOF
+    install -Dt $out/lib/pkgconfig libtcc.pc -m 444
+  '';
+
   outputs = [ "out" "info" "man" ];
 
   doCheck = true;
