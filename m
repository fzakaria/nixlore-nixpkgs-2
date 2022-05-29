From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] smlnj: install manpages
Date: Sun, 29 May 2022 14:48:31 +0000
Message-ID: <175304.patch.0417314b0a87@nixpkgs.nixlore.dev>
In-Reply-To: <175304@nixpkgs.nixlore.dev>
References: <175304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175304/commits/0417314b0a87095806c7874197d80febfce4151d
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/smlnj/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
index 03bdbccd81b4..0579cd41d66e 100644
--- a/pkgs/development/compilers/smlnj/default.nix
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, Libsystem, coreutils }:
+{ lib, stdenv, fetchurl, Libsystem, installShellFiles, coreutils }:
 let
   version = "110.99.2";
   baseurl = "http://smlnj.cs.uchicago.edu/dist/working/${version}";
@@ -56,7 +56,8 @@ in stdenv.mkDerivation {
     sed -i 's|XCODE_SDK_PATH=.*|XCODE_SDK_PATH=${Libsystem}|; s|XCODE_DEV_PATH=.*|XCODE_DEV_PATH=${Libsystem}|; s|INCLFILE=.*|INCLFILE=${Libsystem}/include/unistd.h|' base/runtime/config/gen-posix-names.sh
   '';
 
-  nativeBuildInputs = lib.optionals stdenv.isLinux [ coreutils ];
+  nativeBuildInputs = [ installShellFiles ]
+    ++ lib.optionals stdenv.isLinux [ coreutils ];
 
   unpackPhase = ''
     for s in $sources; do
@@ -64,6 +65,7 @@ in stdenv.mkDerivation {
       cp $s ''${b#*-}
     done
     unpackFile config.tgz
+    unpackFile doc.tgz
     mkdir base
     ./config/unpack $TMP runtime
   '';
@@ -75,6 +77,7 @@ in stdenv.mkDerivation {
   installPhase = ''
     mkdir -pv $out
     cp -rv bin lib $out
+    installManPage doc/man/man*/*
 
     cd $out/bin
     for i in *; do
