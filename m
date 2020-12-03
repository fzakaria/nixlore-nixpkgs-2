From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/misc/emulators/dolphin-emu/master.nix
Date: Thu, 03 Dec 2020 04:41:41 +0000
Message-ID: <105749.patch.3b428cf65bff@nixpkgs.nixlore.dev>
In-Reply-To: <105749@nixpkgs.nixlore.dev>
References: <105749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105749/commits/3b428cf65bffbfb502dc7b0d07a8720e2f98d99d
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dolphin-emu/master.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
index 86c8f124a70c..270ffde38bc9 100644
--- a/pkgs/misc/emulators/dolphin-emu/master.nix
+++ b/pkgs/misc/emulators/dolphin-emu/master.nix
@@ -72,8 +72,7 @@ in stdenv.mkDerivation rec {
     cp -r ${desktopItem}/share/applications $out/share
     ln -sf $out/bin/dolphin-emu $out/bin/dolphin-emu-master
   '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    mkdir -p $out/etc/udev/rules.d/
-    cp $src/Data/51-usb-device.rules $out/etc/udev/rules.d/
+    install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
   '';
 
   meta = with lib; {
