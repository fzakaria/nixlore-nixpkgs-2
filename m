From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] flake: drop libVersionInfoOverlay
Date: Sun, 24 Sep 2023 15:15:55 +0000
Message-ID: <257100.patch.b96ba988d670@nixpkgs.nixlore.dev>
In-Reply-To: <257100@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100/commits/b96ba988d670ddb0e26ede4e3482624f4158a649
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really a pkgs overlay, but a lib overlay.
---
 flake.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/flake.nix b/flake.nix
index 9b437c169a4f..f16bc7d05fce 100644
--- a/flake.nix
+++ b/flake.nix
@@ -15,10 +15,6 @@
       forAllSystems = lib.genAttrs lib.systems.flakeExposed;
     in
     {
-      overlays.setLibVersionInfo = final: prev: {
-        lib = prev.lib.extend libVersionInfoOverlay;
-      };
-
       lib = lib.extend (final: prev: {
 
         nixos = import ./nixos/lib { lib = final; };
@@ -53,7 +49,9 @@
       # which keeps `nix flake show` on Nixpkgs reasonably fast, though less
       # information rich.
       legacyPackages = forAllSystems (system:
-        (import ./. { inherit system; }).extend self.overlays.setLibVersionInfo
+        (import ./. { inherit system; }).extend (final: prev: {
+          lib = prev.lib.extend libVersionInfoOverlay;
+        })
       );
 
       nixosModules = {
