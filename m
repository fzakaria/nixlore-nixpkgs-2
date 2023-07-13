From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: remove `-lc` from `SHLIB_LC` instead of setting `SHLIB_LC=""`
Date: Thu, 13 Jul 2023 09:03:22 +0000
Message-ID: <243230.patch.32de225cc6bf@nixpkgs.nixlore.dev>
In-Reply-To: <243230@nixpkgs.nixlore.dev>
References: <243230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243230/commits/32de225cc6bf8324c01718520490848228886be6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for breakage of pkgsCross.<anything-windows-ish>
---
 pkgs/development/compilers/gcc/common/pre-configure.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
index 2561246a66f9..f814914a75bb 100644
--- a/pkgs/development/compilers/gcc/common/pre-configure.nix
+++ b/pkgs/development/compilers/gcc/common/pre-configure.nix
@@ -120,7 +120,8 @@ in lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
   (lib.optionalString (!stdenv.targetPlatform.isPower) ''
     echo 'libgcc.a: crti.o crtn.o' >> libgcc/Makefile.in
   '' + ''
-    echo 'SHLIB_LC=' >> libgcc/Makefile.in
+    find libgcc/config -name t-\* \
+      -exec sed -i 's/\(SHLIB_LC.*=.*\)-lc\b/\1/' {} \;
   '')
 
 + lib.optionalString (!enableMultilib && hostPlatform.is64bit && !hostPlatform.isMips64n32) ''
