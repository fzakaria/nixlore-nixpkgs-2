From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] Revert "fetchurl: drop vendored fetchurl.nix"
Date: Sun, 28 Aug 2022 09:29:58 +0000
Message-ID: <188587.patch.54ec6c5a03ca@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587/commits/54ec6c5a03ca31ecb10ad63c8f94fe1b1b8667dc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 30a099f3628b711b734ef9f18cab264061530b74.
---
 pkgs/build-support/fetchurl/boot.nix         |  7 ++--
 pkgs/build-support/fetchurl/nix-fetchurl.nix | 44 ++++++++++++++++++++
 2 files changed, 47 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/build-support/fetchurl/nix-fetchurl.nix

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index 4853a20e34af..57b2f77fd38a 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -9,7 +9,6 @@ let mirrors = import ./mirrors.nix; in
 , sha256 ? ""
 , hash ? ""
 , name ? baseNameOf (toString url)
-, __impure ? false
 , postFetch ? null
 }@args:
 
@@ -18,8 +17,8 @@ assert hash != "" -> sha256 == "";
 assert sha256 != "" -> hash == "";
 
 if postFetch==null
-then import <nix/fetchurl.nix> {
-  inherit system hash sha256 name __impure;
+then import ./nix-fetchurl.nix {
+  inherit system hash sha256 name;
 
   url =
     # Handle mirror:// URIs. Since <nix/fetchurl.nix> currently
@@ -33,7 +32,7 @@ else stdenv.mkDerivation {
   srcs = [ ];
   unpackPhase = ''
     runHook preUnpack
-    cp '${fetchurl (args // { postFetch = null; hash = ""; sha256 = ""; __impure=true; })}' $out
+    cp '${fetchurl (args // { postFetch = null; hash = ""; sha256 = ""; })}' $out
     chmod +w $out
     runHook postUnpack
   '';
diff --git a/pkgs/build-support/fetchurl/nix-fetchurl.nix b/pkgs/build-support/fetchurl/nix-fetchurl.nix
new file mode 100644
index 000000000000..5d64c277326c
--- /dev/null
+++ b/pkgs/build-support/fetchurl/nix-fetchurl.nix
@@ -0,0 +1,44 @@
+# this file was copied from https://github.com/NixOS/nix and modified to
+# add support for marking fetches as __impure derivations.
+
+{ system ? "" # obsolete
+, url
+, hash ? "" # an SRI hash
+
+# Legacy hash specification
+, md5 ? "", sha1 ? "", sha256 ? "", sha512 ? ""
+, outputHash ?
+    if hash != "" then hash else if sha512 != "" then sha512 else if sha1 != "" then sha1 else if md5 != "" then md5 else sha256
+, outputHashAlgo ?
+    if hash != "" then "" else if sha512 != "" then "sha512" else if sha1 != "" then "sha1" else if md5 != "" then "md5" else "sha256"
+
+, executable ? false
+, unpack ? false
+, name ? baseNameOf (toString url)
+}:
+
+derivation ({
+  builder = "builtin:fetchurl";
+
+  # New-style output content requirements.
+  outputHashMode = if unpack || executable then "recursive" else "flat";
+  __impure = outputHash=="";
+
+  inherit name url executable unpack;
+
+  system = "builtin";
+
+  # No need to double the amount of network traffic
+  preferLocalBuild = true;
+
+  impureEnvVars = [
+    # We borrow these environment variables from the caller to allow
+    # easy proxy configuration.  This is impure, but a fixed-output
+    # derivation like fetchurl is allowed to do so since its result is
+    # by definition pure.
+    "http_proxy" "https_proxy" "ftp_proxy" "all_proxy" "no_proxy"
+  ];
+
+  # To make "nix-prefetch-url" work.
+  urls = [ url ];
+} // (if outputHash=="" then { } else { inherit outputHashAlgo outputHash; }))
