From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entire: 0.13.6 -> 0.14.0
Date: Fri, 11 Dec 2026 16:48:44 +0000
Message-ID: <600904.patch.1ffb982c6070@nixpkgs.nixlore.dev>
In-Reply-To: <600904@nixpkgs.nixlore.dev>
References: <600904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600904/commits/1ffb982c6070d0bed11eca259e250e92ed076821
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entire/package.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
index 94597b71c47a..935d042c2ff5 100644
--- a/pkgs/by-name/en/entire/package.nix
+++ b/pkgs/by-name/en/entire/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGo127Module,
   fetchFromGitHub,
+  fetchurl,
   installShellFiles,
   git,
   stdenv,
@@ -9,20 +10,37 @@
   nix-update-script,
 }:
 
-buildGo127Module (finalAttrs: {
+let
+  # Entire requires Go 1.27.5 or newer.
+  buildGoModule = buildGo127Module.override (
+    { go, ... }:
+    lib.optionalAttrs (lib.versionOlder go.version "1.27.5") {
+      go = go.overrideAttrs (
+        finalAttrs: _: {
+          version = "1.27.5";
+          src = fetchurl {
+            url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
+            hash = "sha256-cri6xmlmaxpycG8HA7q/iTbzFhg6/UzcR5rbKlmzR3k=";
+          };
+        }
+      );
+    }
+  );
+in
+buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "entire";
-  version = "0.13.6";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "entireio";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YISMBcYgKR1AKDUbvSgDPlUz6yJYnSoApS16NdI9PrQ=";
+    hash = "sha256-v+I/KTeqgaFapTgxIqmJesi3iNlgMT/XHOAoaHFUKjs=";
   };
 
-  vendorHash = "sha256-cN2Qr6SMR6eUlF108QKQyf7KMMRcxDJSFwATSj9iMUo=";
+  vendorHash = "sha256-3ZK6+QVRwDMqW+0a9YFsxbNDYay3zRJ7o7hXE9MjYgs=";
 
   subPackages = [
     "cmd/entire"
