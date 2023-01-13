From: "tross" <tross@ezoic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flake: pass lib
Date: Fri, 13 Jan 2023 19:26:30 +0000
Message-ID: <210568.patch.4e4f9e66cfd6@nixpkgs.nixlore.dev>
In-Reply-To: <210568@nixpkgs.nixlore.dev>
References: <210568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210568/commits/4e4f9e66cfd6b0983152fce9fe2aedf55b322129
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/flake.nix b/flake.nix
index f9442d8ea2d2..ba57c9c62e55 100644
--- a/flake.nix
+++ b/flake.nix
@@ -5,17 +5,7 @@
 
   outputs = { self }:
     let
-      jobs = import ./pkgs/top-level/release.nix {
-        nixpkgs = self;
-      };
-
-      lib = import ./lib;
-
-      forAllSystems = lib.genAttrs lib.systems.flakeExposed;
-    in
-    {
-      lib = lib.extend (final: prev: {
-
+      lib = (import ./lib).extend (final: prev: {
         nixos = import ./nixos/lib { lib = final; };
 
         nixosSystem = args:
@@ -35,6 +25,16 @@
           );
       });
 
+      jobs = import ./pkgs/top-level/release.nix {
+        inherit lib;
+        nixpkgs = self;
+      };
+
+      forAllSystems = lib.genAttrs lib.systems.flakeExposed;
+    in
+    {
+      inherit lib;
+
       checks.x86_64-linux.tarball = jobs.tarball;
 
       htmlDocs = {
