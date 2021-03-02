From: "Luigi Sartor Piucco" <luigipiucco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] steam: add missing vulkan-loader
Date: Tue, 02 Mar 2021 20:22:19 +0000
Message-ID: <114884.patch.d3f90b2d0423@nixpkgs.nixlore.dev>
In-Reply-To: <114884@nixpkgs.nixlore.dev>
References: <114884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114884/commits/d3f90b2d0423b5e099a722bd15fb5df88eb353d3
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It mostly works without it, but a pressure-vessel maintainer (@smcv)
said it's necessary, not having it may cause problems later.
---
 pkgs/games/steam/fhsenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 42faaf287d76..5ae812840d06 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -140,6 +140,7 @@ in buildFHSUserEnv rec {
 
     # dependencies for mesa drivers, needed inside pressure-vessel
     mesa.drivers
+    vulkan-loader
     expat
     wayland
     xlibs.libxcb
