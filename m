From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: do not install mesa drivers
Date: Tue, 15 Mar 2022 05:42:17 +0000
Message-ID: <164207.patch.796c0ef6f69e@nixpkgs.nixlore.dev>
In-Reply-To: <164207@nixpkgs.nixlore.dev>
References: <164207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164207/commits/796c0ef6f69e4e95a69f87cd370c2a1e7659038f
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These should be found in /run/opengl-driver/lib/
on relevant system configurations.
---
 pkgs/games/steam/fhsenv.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 37ec8ef8c7e2..10709102ecf2 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -131,7 +131,6 @@ in buildFHSUserEnv rec {
     rtmpdump
 
     # dependencies for mesa drivers, needed inside pressure-vessel
-    mesa.drivers
     mesa.llvmPackages.llvm.lib
     vulkan-loader
     expat
