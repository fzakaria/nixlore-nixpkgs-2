From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hid-nintendo: refactor
Date: Sat, 01 Apr 2023 02:52:00 +0000
Message-ID: <224161.patch.415fe2471a3d@nixpkgs.nixlore.dev>
In-Reply-To: <224161@nixpkgs.nixlore.dev>
References: <224161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224161/commits/415fe2471a3d3546f3f29d99d9109568d0043e9d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/hid-nintendo/default.nix            | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-nintendo/default.nix b/pkgs/os-specific/linux/hid-nintendo/default.nix
index 7d01120b2f3f..e21fdf58fdf3 100644
--- a/pkgs/os-specific/linux/hid-nintendo/default.nix
+++ b/pkgs/os-specific/linux/hid-nintendo/default.nix
@@ -1,14 +1,18 @@
-{ lib, stdenv, fetchFromGitHub, kernel }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, kernel
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (self: {
   pname = "hid-nintendo";
   version = "3.2";
 
   src = fetchFromGitHub {
     owner = "nicman23";
     repo = "dkms-hid-nintendo";
-    rev = version;
-    sha256 = "1c262xarslicn9ildndl66sf97i5pzwzra54zh2rp11j7kkvvbyr";
+    rev = self.version;
+    hash = "sha256-2a+95zwyhJsF/KSo/Pm/JZ7ktDG02UZjsixSnVUXRrA=";
   };
 
   setSourceRoot = ''
@@ -27,12 +31,12 @@ stdenv.mkDerivation rec {
   installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
   installTargets = [ "modules_install" ];
 
-  meta = with lib; {
-    description = "A Nintendo HID kernel module";
+  meta = {
     homepage = "https://github.com/nicman23/dkms-hid-nintendo";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.rencire ];
-    platforms = platforms.linux;
-    broken = versionOlder kernel.version "4.14";
+    description = "A Nintendo HID kernel module";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    broken = lib.versionOlder kernel.version "4.14";
   };
-}
+})
