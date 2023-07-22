From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixos/installer/cd-dvd/iso-image: use `boot.loader.defaults.timeout`
Date: Sat, 22 Jul 2023 20:41:23 +0000
Message-ID: <244907.patch.701ef4ca5670@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/701ef4ca5670ec13f6f71260a4a9faf67865518b
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of `boot.loader.timeout`.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 6adb94e09aff..26d03b69ccad 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -75,18 +75,18 @@ let
   # Timeout in syslinux is in units of 1/10 of a second.
   # null means max timeout (35996, just under 1h in 1/10 seconds)
   # 0 means disable timeout
-  syslinuxTimeout = if config.boot.loader.timeout == null then
+  syslinuxTimeout = if config.boot.loader.defaults.timeout == null then
       35996
     else
-      config.boot.loader.timeout * 10;
+      config.boot.loader.defaults.timeout * 10;
 
   # Timeout in grub is in seconds.
   # null means max timeout (infinity)
   # 0 means disable timeout
-  grubEfiTimeout = if config.boot.loader.timeout == null then
+  grubEfiTimeout = if config.boot.loader.defaults.timeout == null then
       -1
     else
-      config.boot.loader.timeout;
+      config.boot.loader.defaults.timeout;
 
   # The configuration file for syslinux.
 
@@ -870,7 +870,7 @@ in
         }
       ];
 
-    boot.loader.timeout = 10;
+    boot.loader.defaults.timeout = lib.mkDefault 10;
 
     # Create the ISO image.
     system.build.isoImage = pkgs.callPackage ../../../lib/make-iso9660-image.nix ({
