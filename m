From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] deepin.dde-launcher: fix build with new dtk
Date: Wed, 19 Apr 2023 06:58:46 +0000
Message-ID: <227010.patch.642f20cae1eb@nixpkgs.nixlore.dev>
In-Reply-To: <227010@nixpkgs.nixlore.dev>
References: <227010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227010/commits/642f20cae1ebf9e9495d0154adc6922ea30ada7d
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/core/dde-launcher/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/deepin/core/dde-launcher/default.nix b/pkgs/desktops/deepin/core/dde-launcher/default.nix
index cd73cf8dc7e0..7d850c544d53 100644
--- a/pkgs/desktops/deepin/core/dde-launcher/default.nix
+++ b/pkgs/desktops/deepin/core/dde-launcher/default.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation rec {
   };
 
   postPatch = ''
+    #fix build with new dtk(https://github.com/linuxdeepin/dde-launcher/pull/369)
+    substituteInPlace src/windowedframe.h \
+      --replace "#include <dregionmonitor.h>" " "
     substituteInPlace src/boxframe/{backgroundmanager.cpp,boxframe.cpp} \
       --replace "/usr/share/backgrounds" "/run/current-system/sw/share/backgrounds"
     substituteInPlace dde-launcher.desktop dde-launcher-wapper src/dbusservices/com.deepin.dde.Launcher.service \
