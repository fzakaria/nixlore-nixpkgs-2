From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add devShell attribute to darwin too
Date: Sun, 18 Dec 2022 17:44:30 +0000
Message-ID: <206728.patch.0999d997a1e3@nixpkgs.nixlore.dev>
In-Reply-To: <206728@nixpkgs.nixlore.dev>
References: <206728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206728/commits/0999d997a1e3bc0bdd9530f8bd6efb92c43d1dee
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 9a7cd9aa9dee..a9f2c420d1b7 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -34,6 +34,7 @@
       cpio = fetch { file = "cpio"; sha256 = "sha256-SWkwvLaFyV44kLKL2nx720SvcL4ej/p2V/bX3uqAGO0="; };
       tarball = fetch { file = "bootstrap-tools.cpio.bz2"; sha256 = "sha256-kRC/bhCmlD4L7KAvJQgcukk7AinkMz4IwmG1rqlh5tA="; executable = false; };
     }
+, defaultDevShell
 }:
 
 assert crossSystem == localSystem;
@@ -149,7 +150,7 @@ rec {
       thisStdenv = import ../generic {
         name = "${name}-stdenv-darwin";
 
-        inherit config shell extraBuildInputs;
+        inherit config shell extraBuildInputs defaultDevShell;
 
         extraNativeBuildInputs = extraNativeBuildInputs ++ lib.optionals doUpdateAutoTools [
           last.pkgs.updateAutotoolsGnuConfigScriptsHook
@@ -668,7 +669,7 @@ rec {
     import ../generic rec {
       name = "stdenv-darwin";
 
-      inherit config;
+      inherit config defaultDevShell;
       inherit (pkgs.stdenv) fetchurlBoot;
 
       buildPlatform = localSystem;
