From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: Use pkgsBuildHost.mypy
Date: Mon, 01 Aug 2022 10:40:58 +0000
Message-ID: <184547.patch.9a4d2a113608@nixpkgs.nixlore.dev>
In-Reply-To: <184547@nixpkgs.nixlore.dev>
References: <184547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184547/commits/9a4d2a113608d93b985aadc77d3bf33057198e92
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.mypy is not spliced, so we need to specify pkgsBuildHost.mypy for
checkedSystemdBootBuilder to support cross-compilation
---
 nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 1a1dcaea9c89..229f76590489 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -48,7 +48,7 @@ let
   };
 
   checkedSystemdBootBuilder = pkgs.runCommand "systemd-boot" {
-    nativeBuildInputs = [ pkgs.mypy ];
+    nativeBuildInputs = [ pkgs.pkgsBuildHost.mypy ];
   } ''
     install -m755 ${systemdBootBuilder} $out
     mypy \
