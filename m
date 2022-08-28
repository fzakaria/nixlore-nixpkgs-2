From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] fetchurl/boot.nix: signal using `impure` rather than `outputHash=""`
Date: Sun, 28 Aug 2022 09:29:59 +0000
Message-ID: <188587.patch.34f871a527b6@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587/commits/34f871a527b67ff777a5abb99cda2ee2955de133
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The method for signaling that `__impure` is desired went through a few minor
revisions between this PR being filed and https://github.com/NixOS/nix/pull/7052
being merged.  This commit accounts for those changes so the "pre-Nix-2.12
emulation" uses the same interface that Nix 2.12 will use.

See also: https://github.com/NixOS/nix/pull/7052#discussion_r972785014
---
 pkgs/build-support/fetchurl/boot.nix         | 4 +++-
 pkgs/build-support/fetchurl/nix-fetchurl.nix | 4 ++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index 57b2f77fd38a..718e0f164b86 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -10,6 +10,7 @@ let mirrors = import ./mirrors.nix; in
 , hash ? ""
 , name ? baseNameOf (toString url)
 , postFetch ? null
+, impure ? false
 }@args:
 
 # assert at most one hash is set
@@ -19,6 +20,7 @@ assert sha256 != "" -> hash == "";
 if postFetch==null
 then import ./nix-fetchurl.nix {
   inherit system hash sha256 name;
+  inherit impure;
 
   url =
     # Handle mirror:// URIs. Since <nix/fetchurl.nix> currently
@@ -32,7 +34,7 @@ else stdenv.mkDerivation {
   srcs = [ ];
   unpackPhase = ''
     runHook preUnpack
-    cp '${fetchurl (args // { postFetch = null; hash = ""; sha256 = ""; })}' $out
+    cp '${fetchurl (args // { postFetch = null; impure = true; hash = ""; sha256 = ""; })}' $out
     chmod +w $out
     runHook postUnpack
   '';
diff --git a/pkgs/build-support/fetchurl/nix-fetchurl.nix b/pkgs/build-support/fetchurl/nix-fetchurl.nix
index 5d64c277326c..ea1a7a402fc3 100644
--- a/pkgs/build-support/fetchurl/nix-fetchurl.nix
+++ b/pkgs/build-support/fetchurl/nix-fetchurl.nix
@@ -15,6 +15,7 @@
 , executable ? false
 , unpack ? false
 , name ? baseNameOf (toString url)
+, impure ? false
 }:
 
 derivation ({
@@ -22,7 +23,6 @@ derivation ({
 
   # New-style output content requirements.
   outputHashMode = if unpack || executable then "recursive" else "flat";
-  __impure = outputHash=="";
 
   inherit name url executable unpack;
 
@@ -41,4 +41,4 @@ derivation ({
 
   # To make "nix-prefetch-url" work.
   urls = [ url ];
-} // (if outputHash=="" then { } else { inherit outputHashAlgo outputHash; }))
+} // (if impure then { __impure = true; } else { inherit outputHashAlgo outputHash; }))
