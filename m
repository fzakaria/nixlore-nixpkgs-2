From: "Aidan Gauland" <aidalgol+git@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] roccat-tools: Fix udev rules
Date: Wed, 13 Apr 2022 09:34:44 +0000
Message-ID: <168463.patch.0bc9c2191509@nixpkgs.nixlore.dev>
In-Reply-To: <168463@nixpkgs.nixlore.dev>
References: <168463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168463/commits/0bc9c2191509bc69bcf07c7947e151b1bd6c287b
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file 90-roccat-kone.rules contains references to /bin/sh, /sbin/modprobe,
and /bin/echo, so these need to be corrected to point to the nix store.
---
 pkgs/os-specific/linux/roccat-tools/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/roccat-tools/default.nix b/pkgs/os-specific/linux/roccat-tools/default.nix
index 1eba2511b987..121ecabc9706 100644
--- a/pkgs/os-specific/linux/roccat-tools/default.nix
+++ b/pkgs/os-specific/linux/roccat-tools/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, cmake, pkg-config, gettext
+{ lib, pkgs, stdenv, fetchurl, cmake, pkg-config, gettext
 , dbus, dbus-glib, libgaminggear, libgudev, lua
-, harfbuzz
+, harfbuzz, runtimeShell, coreutils, kmod
 }:
 
 stdenv.mkDerivation rec {
@@ -19,10 +19,16 @@ stdenv.mkDerivation rec {
       /return/c \
         return g_build_path("/", g_get_user_data_dir(), "roccat", NULL);
     }' libroccat/roccat_helper.c
+
+    substituteInPlace udev/90-roccat-kone.rules \
+      --replace "/bin/sh" "${runtimeShell}" \
+      --replace "/sbin/modprobe" "${kmod}/bin/modprobe" \
+      --replace "/bin/echo" "${coreutils}/bin/echo"
   '';
 
   nativeBuildInputs = [ cmake pkg-config gettext ];
   buildInputs = [ dbus dbus-glib libgaminggear libgudev lua ];
+  runtimeDeps = [ coreutils kmod ];
 
   cmakeFlags = [
     "-DUDEVDIR=\${out}/lib/udev/rules.d"
