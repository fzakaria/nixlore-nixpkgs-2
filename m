From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-boot: fix cross-compilation
Date: Thu, 06 Jul 2023 17:15:40 +0000
Message-ID: <241958.patch.75e1ccf9073b@nixpkgs.nixlore.dev>
In-Reply-To: <241958@nixpkgs.nixlore.dev>
References: <241958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241958/commits/75e1ccf9073bf5d8eb26cf4cb75f910da9897334
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix cross-compiling for u-boot when the build process requires using a
tool under u-boot's ./tools directory (e.g. `mkeficapsule`). Since these
tools can be run by the build platform during the build, duplicate the
dependencies for building these packages to `nativeBuildInputs`.
---
 pkgs/misc/uboot/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 517f9e784a61..74c33e7c59b3 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -61,7 +61,6 @@ let
     '';
 
     nativeBuildInputs = [
-      ncurses # tools/kwboot
       bc
       bison
       dtc
@@ -73,6 +72,9 @@ let
       ]))
       swig
       which # for scripts/dtc-version.sh
+      ncurses # tools/kwboot
+      libuuid # tools/mkeficapsule
+      gnutls # tools/mkeficapsule
     ];
     depsBuildBuild = [ buildPackages.stdenv.cc ];
 
