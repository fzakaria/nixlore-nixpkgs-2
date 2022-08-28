From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] fetchurl: drop vendored fetchurl.nix
Date: Sun, 28 Aug 2022 09:29:53 +0000
Message-ID: <188587.patch.30a099f3628b@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587/commits/30a099f3628b711b734ef9f18cab264061530b74
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit assumes that https://github.com/NixOS/nix/pull/7052 merges.  If it
has not yet merged and you did not cherry-pick it into your copy of Nix, revert
this commit before testing.
---
 pkgs/build-support/fetchurl/boot.nix         |  7 ++--
 pkgs/build-support/fetchurl/nix-fetchurl.nix | 44 --------------------
 2 files changed, 4 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/build-support/fetchurl/nix-fetchurl.nix

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index c292a13cd540..a70dbe4204c4 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -9,6 +9,7 @@ let mirrors = import ./mirrors.nix; in
 , sha256 ? ""
 , hash ? ""
 , name ? baseNameOf (toString url)
+, __impure ? false
 , postFetch ? null
 }@args:
 
@@ -17,8 +18,8 @@ assert hash != "" -> sha256 == "";
 assert sha256 != "" -> hash == "";
 
 if postFetch==null
-then import ./nix-fetchurl.nix {
-  inherit system hash sha256 name;
+then import <nix/fetchurl.nix> {
+  inherit system hash sha256 name __impure;
 
   url =
     # Handle mirror:// URIs. Since <nix/fetchurl.nix> currently
@@ -32,7 +33,7 @@ else stdenv.mkDerivation {
   srcs = [ ];
   unpackPhase = ''
     runHook preUnpack
-    cp '${fetchurl (args // { postFetch=null; hash=""; sha256=""; })}' $out
+    cp '${fetchurl (args // { postFetch=null; hash=""; sha256=""; __impure=true; })}' $out
     chmod +w $out
     runHook postUnpack
   '';
diff --git a/pkgs/build-support/fetchurl/nix-fetchurl.nix b/pkgs/build-support/fetchurl/nix-fetchurl.nix
deleted file mode 100644
index 5d64c277326c..000000000000
--- a/pkgs/build-support/fetchurl/nix-fetchurl.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-# this file was copied from https://github.com/NixOS/nix and modified to
-# add support for marking fetches as __impure derivations.
-
-{ system ? "" # obsolete
-, url
-, hash ? "" # an SRI hash
-
-# Legacy hash specification
-, md5 ? "", sha1 ? "", sha256 ? "", sha512 ? ""
-, outputHash ?
-    if hash != "" then hash else if sha512 != "" then sha512 else if sha1 != "" then sha1 else if md5 != "" then md5 else sha256
-, outputHashAlgo ?
-    if hash != "" then "" else if sha512 != "" then "sha512" else if sha1 != "" then "sha1" else if md5 != "" then "md5" else "sha256"
-
-, executable ? false
-, unpack ? false
-, name ? baseNameOf (toString url)
-}:
-
-derivation ({
-  builder = "builtin:fetchurl";
-
-  # New-style output content requirements.
-  outputHashMode = if unpack || executable then "recursive" else "flat";
-  __impure = outputHash=="";
-
-  inherit name url executable unpack;
-
-  system = "builtin";
-
-  # No need to double the amount of network traffic
-  preferLocalBuild = true;
-
-  impureEnvVars = [
-    # We borrow these environment variables from the caller to allow
-    # easy proxy configuration.  This is impure, but a fixed-output
-    # derivation like fetchurl is allowed to do so since its result is
-    # by definition pure.
-    "http_proxy" "https_proxy" "ftp_proxy" "all_proxy" "no_proxy"
-  ];
-
-  # To make "nix-prefetch-url" work.
-  urls = [ url ];
-} // (if outputHash=="" then { } else { inherit outputHashAlgo outputHash; }))
