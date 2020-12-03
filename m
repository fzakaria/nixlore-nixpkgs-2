From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dolphinEmu: install udev rules on linux
Date: Thu, 03 Dec 2020 04:41:39 +0000
Message-ID: <105749.patch.0de4e237f50a@nixpkgs.nixlore.dev>
In-Reply-To: <105749@nixpkgs.nixlore.dev>
References: <105749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105749/commits/0de4e237f50a15b66ec0ad6d179e5b85b71f49cb
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows use of GameCube controllers via NixOS udev rules,
e.g. by setting

```nix
services.udev.packages = [ pkgs.dolphinEmu ];
```
---
 pkgs/misc/emulators/dolphin-emu/default.nix | 5 +++++
 pkgs/misc/emulators/dolphin-emu/master.nix  | 3 +++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/misc/emulators/dolphin-emu/default.nix b/pkgs/misc/emulators/dolphin-emu/default.nix
index 0053079d992c..4aaab0dc68b3 100644
--- a/pkgs/misc/emulators/dolphin-emu/default.nix
+++ b/pkgs/misc/emulators/dolphin-emu/default.nix
@@ -108,6 +108,11 @@ stdenv.mkDerivation rec {
     sfml
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/etc/udev/rules.d/
+    cp $src/Data/51-usb-device.rules $out/etc/udev/rules.d/
+  '';
+
   meta = with lib; {
     homepage = "https://dolphin-emu.org/";
     description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
index 8ef7b610a25d..86c8f124a70c 100644
--- a/pkgs/misc/emulators/dolphin-emu/master.nix
+++ b/pkgs/misc/emulators/dolphin-emu/master.nix
@@ -71,6 +71,9 @@ in stdenv.mkDerivation rec {
   postInstall = ''
     cp -r ${desktopItem}/share/applications $out/share
     ln -sf $out/bin/dolphin-emu $out/bin/dolphin-emu-master
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/etc/udev/rules.d/
+    cp $src/Data/51-usb-device.rules $out/etc/udev/rules.d/
   '';
 
   meta = with lib; {
