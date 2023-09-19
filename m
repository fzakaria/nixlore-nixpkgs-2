From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.ena: shadow in-tree install dir, set priority
Date: Tue, 19 Sep 2023 00:58:05 +0000
Message-ID: <255995.patch.3d7e1e82f93f@nixpkgs.nixlore.dev>
In-Reply-To: <255995@nixpkgs.nixlore.dev>
References: <255995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255995/commits/3d7e1e82f93fd356fa392855b5d692c7da285c47
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ensure that the out-of-tree/backport module (this drv) takes
precedence over the ko that is potentially included in
linuxPackages_*.kernel
---
 pkgs/os-specific/linux/ena/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index b6ed869a71f5..cbb78cf8cfc3 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     $STRIP -S ena.ko
-    dest=$out/lib/modules/${kernel.modDirVersion}/misc
+    dest=$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/amazon/ena/
     mkdir -p $dest
     cp ena.ko $dest/
     xz $dest/ena.ko
@@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ eelco sielicki ];
     platforms = platforms.linux;
+    priority = -1;
   };
 }
