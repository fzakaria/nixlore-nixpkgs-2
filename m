From: "Paul Smith" <paulsmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fixes for x86_64-linux
Date: Thu, 06 Jan 2022 01:01:53 +0000
Message-ID: <153665.patch.ea93ecb476d6@nixpkgs.nixlore.dev>
In-Reply-To: <153665@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665/commits/ea93ecb476d6fbb80d52658090987585a7f9d802
X-GitHub-Login: paulsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/parallels-guest.nix |  2 +-
 pkgs/os-specific/linux/prl-tools/default.nix     | 11 +++++++++--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
index 06bacd2f5d2a..bea31e1590e5 100644
--- a/nixos/modules/virtualisation/parallels-guest.nix
+++ b/nixos/modules/virtualisation/parallels-guest.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   prl-tools = config.hardware.parallels.package;
-  aarch64 = stdenv.hostPlatform.system == "aarch64-linux";
+  aarch64 = pkgs.stdenv.hostPlatform.system == "aarch64-linux";
 in
 
 {
diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
index a752bdadca1a..cdd8f05f4be7 100644
--- a/pkgs/os-specific/linux/prl-tools/default.nix
+++ b/pkgs/os-specific/linux/prl-tools/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, makeWrapper, p7zip
-, gawk, utillinux, xorg, glib, dbus-glib, zlib
+, gawk, util-linux, xorg, glib, dbus-glib, zlib
 , kernel ? null, libsOnly ? false
 , fetchurl, undmg, perl, autoPatchelfHook
 }:
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
 
   kernelVersion = if libsOnly then "" else lib.getVersion kernel.name;
   kernelDir = if libsOnly then "" else "${kernel.dev}/lib/modules/${kernelVersion}";
-  scriptPath = lib.concatStringsSep ":" (lib.optionals (!libsOnly) [ "${utillinux}/bin" "${gawk}/bin" ]);
+  scriptPath = lib.concatStringsSep ":" (lib.optionals (!libsOnly) [ "${util-linux}/bin" "${gawk}/bin" ]);
 
   buildPhase = ''
     if test -z "$libsOnly"; then
@@ -107,6 +107,13 @@ stdenv.mkDerivation rec {
 
       cd $out/lib
       ln -s libPrlWl.so.1.0.0 libPrlWl.so.1
+      ${if aarch64 then "" else "
+      ln -s libGL.so.1.0.0 libGL.so
+      ln -s libGL.so.1.0.0 libGL.so.1
+      ln -s libPrlDRI.so.1.0.0 libPrlDRI.so.1
+      ln -s libEGL.so.1.0.0 libEGL.so.1
+      ln -s libgbm.so.1.0.0 libgbm.so.1
+      "}
     )
   '';
 
