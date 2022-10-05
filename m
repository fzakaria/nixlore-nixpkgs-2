From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/hidpi: Minor refactor
Date: Wed, 05 Oct 2022 14:24:53 +0000
Message-ID: <194594.patch.fc65af6a746c@nixpkgs.nixlore.dev>
In-Reply-To: <194594@nixpkgs.nixlore.dev>
References: <194594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594/commits/fc65af6a746ca0d9b219775655f8ed4c079caa99
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/hidpi.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/video/hidpi.nix b/nixos/modules/hardware/video/hidpi.nix
index f907d0a4706e..c48d1dbe18eb 100644
--- a/nixos/modules/hardware/video/hidpi.nix
+++ b/nixos/modules/hardware/video/hidpi.nix
@@ -13,9 +13,11 @@ with lib;
 
 
     # Disable font anti-aliasing, hinting, and sub-pixel rendering by default
-    fonts.fontconfig.antialias = mkDefault false;
-    fonts.fontconfig.hinting.enable = mkDefault false;
-    fonts.fontconfig.subpixel.lcdfilter = mkDefault "none";
+    fonts.fontconfig = {
+      antialias = mkDefault false;
+      hinting.enable = mkDefault false;
+      subpixel.lcdfilter = mkDefault "none";
+    };
 
     # TODO Find reasonable defaults X11 & wayland
   };
