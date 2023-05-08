From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: add deepin closure
Date: Mon, 08 May 2023 10:28:42 +0000
Message-ID: <230653.patch.82c778627ddd@nixpkgs.nixlore.dev>
In-Reply-To: <230653@nixpkgs.nixlore.dev>
References: <230653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230653/commits/82c778627ddd05c893882ff5966e496e2e7424ad
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index 78a74af41242..93ebe000fc00 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -405,6 +405,12 @@ in rec {
         services.xserver.desktopManager.pantheon.enable = true;
       });
 
+    deepin = makeClosure ({ ... }:
+      { services.xserver.enable = true;
+        services.xserver.displayManager.lightdm.enable = true;
+        services.xserver.desktopManager.deepin.enable = true;
+      });
+
     # Linux/Apache/PostgreSQL/PHP stack.
     lapp = makeClosure ({ pkgs, ... }:
       { services.httpd.enable = true;
