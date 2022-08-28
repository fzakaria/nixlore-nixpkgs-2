From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] fetchurl/boot.nix: accept postFetch parameter
Date: Sun, 28 Aug 2022 09:29:49 +0000
Message-ID: <188587.patch.9d8b7b3e6133@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587/commits/9d8b7b3e6133e6be6b6145d1532f281876ce67a4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/boot.nix | 28 +++++++++++++++++++++++++---
 pkgs/stdenv/darwin/default.nix       |  2 ++
 pkgs/stdenv/linux/default.nix        |  2 ++
 3 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index 5ca18a56eeb3..c292a13cd540 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -1,19 +1,23 @@
 let mirrors = import ./mirrors.nix; in
 
-{ system }:
+{ system
+, stdenv
+, fetchurl }:
 
 { url ? builtins.head urls
 , urls ? []
 , sha256 ? ""
 , hash ? ""
 , name ? baseNameOf (toString url)
-}:
+, postFetch ? null
+}@args:
 
 # assert at most one hash is set
 assert hash != "" -> sha256 == "";
 assert sha256 != "" -> hash == "";
 
-import <nix/fetchurl.nix> {
+if postFetch==null
+then import ./nix-fetchurl.nix {
   inherit system hash sha256 name;
 
   url =
@@ -23,3 +27,21 @@ import <nix/fetchurl.nix> {
     if m == null then url
     else builtins.head (mirrors.${builtins.elemAt m 0}) + (builtins.elemAt m 1);
 }
+else stdenv.mkDerivation {
+  inherit name;
+  srcs = [ ];
+  unpackPhase = ''
+    runHook preUnpack
+    cp '${fetchurl (args // { postFetch=null; hash=""; sha256=""; })}' $out
+    chmod +w $out
+    runHook postUnpack
+  '';
+  installPhase = ''
+    runHook preInstall
+  '' + postFetch + ''
+    runHook postInstall
+  '';
+  outputHash = if hash != "" then hash else sha256;
+  outputHashAlgo = if hash != "" then "" else "sha256";
+  outputHashMode = "flat";
+}
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index ff56f1de0226..f06e4c3f0793 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -186,6 +186,8 @@ rec {
 
         fetchurlBoot = import ../../build-support/fetchurl {
           inherit lib;
+          inherit (prevStage) stdenv;
+          fetchurl = thisStdenv.fetchurlBoot;
           stdenvNoCC = stage0.stdenv;
           curl = bootstrapTools;
         };
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 6e61b6f12be1..bfb0f59f70e1 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -104,6 +104,8 @@ let
 
         fetchurlBoot = import ../../build-support/fetchurl/boot.nix {
           inherit system;
+          inherit (prevStage) stdenv;
+          fetchurl = thisStdenv.fetchurlBoot;
         };
 
         cc = if prevStage.gcc-unwrapped == null
