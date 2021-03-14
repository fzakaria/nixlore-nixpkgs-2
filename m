From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: xlibs -> xorg
Date: Sun, 14 Mar 2021 21:18:35 +0000
Message-ID: <116352.patch.e49888983dbc@nixpkgs.nixlore.dev>
In-Reply-To: <116352@nixpkgs.nixlore.dev>
References: <116352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116352/commits/e49888983dbc597942bddfe6311ce15c7c277585
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `allowAliases = false;`.
---
 pkgs/games/steam/fhsenv.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 6692f9bd9b2e..3600b2f1442a 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -143,10 +143,10 @@ in buildFHSUserEnv rec {
     vulkan-loader
     expat
     wayland
-    xlibs.libxcb
-    xlibs.libXdamage
-    xlibs.libxshmfence
-    xlibs.libXxf86vm
+    xorg.libxcb
+    xorg.libXdamage
+    xorg.libxshmfence
+    xorg.libXxf86vm
     llvm_11.lib
     libelf
   ] ++ (if (!nativeOnly) then [
