From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/hidpi: Don't set subpixel order
Date: Wed, 05 Oct 2022 14:24:52 +0000
Message-ID: <194594.patch.e1220cf12132@nixpkgs.nixlore.dev>
In-Reply-To: <194594@nixpkgs.nixlore.dev>
References: <194594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594/commits/e1220cf121328e2f851a0a8458a2891d07361a60
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has no effect with `subpixel.lcdfilter = "none"`.

If the user overrides the module's default, the correct subpixel order
depends on their actual monitor, and cannot be known by this module.
---
 nixos/modules/hardware/video/hidpi.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/hardware/video/hidpi.nix b/nixos/modules/hardware/video/hidpi.nix
index db325976e26c..f907d0a4706e 100644
--- a/nixos/modules/hardware/video/hidpi.nix
+++ b/nixos/modules/hardware/video/hidpi.nix
@@ -15,10 +15,7 @@ with lib;
     # Disable font anti-aliasing, hinting, and sub-pixel rendering by default
     fonts.fontconfig.antialias = mkDefault false;
     fonts.fontconfig.hinting.enable = mkDefault false;
-    fonts.fontconfig.subpixel = {
-      rgba = mkDefault "none";
-      lcdfilter = mkDefault "none";
-    };
+    fonts.fontconfig.subpixel.lcdfilter = mkDefault "none";
 
     # TODO Find reasonable defaults X11 & wayland
   };
