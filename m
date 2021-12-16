From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/xserver: set correct LD_LIBRARY_PATH for opengl driver
Date: Thu, 16 Dec 2021 21:43:57 +0000
Message-ID: <151019.patch.2f846e69c4f4@nixpkgs.nixlore.dev>
In-Reply-To: <151019@nixpkgs.nixlore.dev>
References: <151019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151019/commits/2f846e69c4f46b70cb40330fe7c949a071f6a92f
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got broken by 370d3af0c40c30f1dad763c35a2db637f70e6176.  Previously
it was setting /run/opengl-driver/lib.  `driverLink` is missing the
/lib.
---
 nixos/modules/services/x11/xserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 24d925734423..6b743f61d819 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -703,7 +703,7 @@ in
 
         environment =
           optionalAttrs config.hardware.opengl.setLdLibraryPath
-            { LD_LIBRARY_PATH = pkgs.addOpenGLRunpath.driverLink; }
+            { LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.addOpenGLRunpath.driverLink ]; }
           // cfg.displayManager.job.environment;
 
         preStart =
