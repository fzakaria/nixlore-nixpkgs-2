From: "Mika Tammi" <mika.tammi@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvmtool: unstable-2022-06-09 -> unstable-2023-04-06
Date: Sun, 09 Apr 2023 15:54:35 +0000
Message-ID: <225450.patch.7d56ad92894b@nixpkgs.nixlore.dev>
In-Reply-To: <225450@nixpkgs.nixlore.dev>
References: <225450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225450/commits/7d56ad92894bdf2b23c50cffed5314a6b6141c16
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added support for aarch64-linux and cross-compilation

Signed-off-by: Mika Tammi <mika.tammi@unikie.com>
---
 .../virtualization/kvmtool/default.nix        | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
index 29579a70cde4..4d32836ec6d5 100644
--- a/pkgs/applications/virtualization/kvmtool/default.nix
+++ b/pkgs/applications/virtualization/kvmtool/default.nix
@@ -1,23 +1,31 @@
-{ stdenv, fetchgit, lib }:
+{ stdenv, fetchgit, lib, dtc }:
 
 stdenv.mkDerivation {
   pname = "kvmtool";
-  version = "unstable-2022-06-09";
+  version = "unstable-2023-04-06";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isAarch64 [ dtc ];
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git";
-    rev = "f44af23e3a62e46158341807b0d2d132249b96a8";
-    sha256 = "sha256-M83dCCXU/fkh21x10vx6BLg9Wja1714qW7yxl5zY6z0=";
+    rev = "77b108c6a6f1c66fb7f60a80d17596bb80bda8ad";
+    sha256 = "sha256-wPhqjVpc6I9UOdb6lmzGh797sdvJ5q4dap2ssg8OY5E=";
   };
 
   enableParallelBuilding = true;
-  makeFlags = [ "prefix=${placeholder "out"}" ];
+  makeFlags = [ "prefix=${placeholder "out"}"
+    ] ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+      "LIBFDT_DIR=${dtc}/lib"
+    ] ++ lib.optionals ((stdenv.buildPlatform != stdenv.hostPlatform) && stdenv.hostPlatform.isAarch64) [
+      "CROSS_COMPILE=aarch64-unknown-linux-gnu-"
+      "ARCH=arm64"
+    ];
 
   meta = with lib; {
     description = "A lightweight tool for hosting KVM guests";
     homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/tree/README";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ astro ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
   };
 }
