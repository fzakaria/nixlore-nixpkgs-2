From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] release.nix: use config string for bootstrap tools
Date: Fri, 22 Apr 2022 13:43:11 +0000
Message-ID: <169793.patch.4160ba1b8a9d@nixpkgs.nixlore.dev>
In-Reply-To: <169793@nixpkgs.nixlore.dev>
References: <169793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169793/commits/4160ba1b8a9dba6b9d908e5d47f0fd6fdd0ff4a7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow us to differentiate between bootstrap tools for
e.g. Musl and Glibc.
---
 pkgs/top-level/release.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 0c759095f56d..9e9c84e57306 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -24,6 +24,7 @@ with import ./release-lib.nix { inherit supportedSystems scrubJobs nixpkgsArgs;
 let
 
   systemsWithAnySupport = supportedSystems ++ limitedSupportedSystems;
+  platformsWithAnySupport = map lib.systems.elaborate systemsWithAnySupport;
 
   supportDarwin = lib.genAttrs [
     "x86_64"
@@ -166,17 +167,17 @@ let
         };
 
       stdenvBootstrapTools = with lib;
-        genAttrs systemsWithAnySupport
-          (system: {
+        genAttrs (map (p: p.config) platformsWithAnySupport)
+          (config: {
             inherit
               (import ../stdenv/linux/make-bootstrap-tools.nix {
-                localSystem = { inherit system; };
+                localSystem = { inherit config; };
               })
               dist test;
           })
         # darwin is special in this
         // optionalAttrs supportDarwin.x86_64 {
-          x86_64-darwin =
+          x86_64-apple-darwin =
             let
               bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "x86_64-darwin"; };
             in {
@@ -187,7 +188,7 @@ let
             };
         } // optionalAttrs supportDarwin.aarch64 {
           # Cross compiled bootstrap tools
-          aarch64-darwin =
+          aarch64-apple-darwin =
             let
               bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "x86_64-darwin"; crossSystem = "aarch64-darwin"; };
             in {
