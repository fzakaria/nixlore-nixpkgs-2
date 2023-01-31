From: "Maciej Pasternacki" <maciej@3ofcoins.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] it87: unstable-2022-02-26 -> unstable-2023-01-28, refactor
Date: Tue, 31 Jan 2023 13:32:37 +0000
Message-ID: <213773.patch.87217148ff76@nixpkgs.nixlore.dev>
In-Reply-To: <213773@nixpkgs.nixlore.dev>
References: <213773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213773/commits/87217148ff76a7c9757203a88aeaef66068ec47a
X-GitHub-Login: mpasternacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to current release
- Install to updates/... instead of kernel/... to avoid filename
  conflicts and make modprobe prefer it over in-tree it87.ko.xz
- Compress module
- Update homepage to point at the actual source of the module
- Make it build with 4.x kernel (comment out the "fallthrough;" no-op)
---
 pkgs/os-specific/linux/it87/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
index aa51626986e7..d248b99d3983 100644
--- a/pkgs/os-specific/linux/it87/default.nix
+++ b/pkgs/os-specific/linux/it87/default.nix
@@ -2,15 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "it87-${version}-${kernel.version}";
-  version = "unstable-2022-02-26";
+  version = "unstable-2023-01-28";
 
-  # Original is no longer maintained.
-  # This is the same upstream as the AUR uses.
   src = fetchFromGitHub {
     owner = "frankcrawford";
     repo = "it87";
-    rev = "c93d61adadecb009c92f3258cd3ff14a66efb193";
-    sha256 = "sha256-wVhs//iwZUUGRTk1DpV/SnA7NZ7cFyYbsUbtazlxb6Q=";
+    sha256 = "sha256-YIdr9NQuwv6LE0MXtVp+cSOz60w2c+br9mLqMIrGuAc=";
+    rev = "49975da600368d57333a0b7e44301a578590b1d3";
   };
 
   hardeningDisable = [ "pic" ];
@@ -18,18 +16,21 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   preConfigure = ''
-    sed -i 's|depmod|#depmod|' Makefile
+    sed -i -e 's|depmod|#depmod|' Makefile
+  '' + lib.optionalString (kernel.kernelOlder "5") ''
+    sed -i -e '/^[[:space:]]*fallthrough;/s|^|//|' it87.c
   '';
 
   makeFlags = [
     "TARGET=${kernel.modDirVersion}"
     "KERNEL_MODULES=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
-    "MODDESTDIR=$(out)/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon"
+    "MODDESTDIR=$(out)/lib/modules/${kernel.modDirVersion}/updates/drivers/hwmon"
+    "COMPRESS_XZ=y"
   ];
 
   meta = with lib; {
     description = "Patched module for IT87xx superio chip sensors support";
-    homepage = "https://github.com/hannesha/it87";
+    homepage = "https://github.com/frankcrawford/it87";
     license = licenses.gpl2Plus;
     platforms = [ "x86_64-linux" "i686-linux" ];
     maintainers = teams.lumiguide.members;
