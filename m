From: "Simon Pettersson" <simon.v.pettersson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xserver: fix xkbvalidate for cross compiling.
Date: Sun, 04 Oct 2020 14:40:46 +0000
Message-ID: <99562.patch.78a6bb04f8a5@nixpkgs.nixlore.dev>
In-Reply-To: <99562@nixpkgs.nixlore.dev>
References: <99562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99562/commits/78a6bb04f8a55c31cf49a409cf34ac9b19fe593a
X-GitHub-Login: simonvpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xserver uses the wrong version of xkbvalidate, the one from
buildPackages should be used or else the resulting xkbvalidate binary is
compiled for the target architecture.
---
 nixos/modules/services/x11/xserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 0552095ba955..928cfb8b5d18 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -708,7 +708,7 @@ in
 
     system.extraDependencies = singleton (pkgs.runCommand "xkb-validated" {
       inherit (cfg) xkbModel layout xkbVariant xkbOptions;
-      nativeBuildInputs = [ pkgs.xkbvalidate ];
+      nativeBuildInputs = with pkgs.buildPackages; [ xkbvalidate ];
       preferLocalBuild = true;
     } ''
       xkbvalidate "$xkbModel" "$layout" "$xkbVariant" "$xkbOptions"
