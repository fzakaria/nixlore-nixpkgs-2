From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ghc: Try to explicitly remove terminfo
Date: Sat, 27 May 2023 10:22:03 +0000
Message-ID: <234403.patch.9617c5b82e09@nixpkgs.nixlore.dev>
In-Reply-To: <234403@nixpkgs.nixlore.dev>
References: <234403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234403/commits/9617c5b82e09177c2af3f7ac0c44af69fd32ba53
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it fails with

includes/Rts.h:29:10: error:
     fatal error: windows.h: No such file or directory
       29 | #include <windows.h>
          |          ^~~~~~~~~~~
   |
29 | #include <windows.h>
---
 pkgs/development/compilers/ghc/9.2.7.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/ghc/9.2.7.nix b/pkgs/development/compilers/ghc/9.2.7.nix
index 2ba49a9e22e4..d5dead36eb5b 100644
--- a/pkgs/development/compilers/ghc/9.2.7.nix
+++ b/pkgs/development/compilers/ghc/9.2.7.nix
@@ -108,6 +108,8 @@ let
   '' + lib.optionalString (targetPlatform != hostPlatform) ''
     Stage1Only = ${if targetPlatform.system == hostPlatform.system then "NO" else "YES"}
     CrossCompilePrefix = ${targetPrefix}
+  '' + lib.optionalString (!enableTerminfo) ''
+    WITH_TERMINFO = NO
   '' + lib.optionalString (!enableProfiledLibs) ''
     GhcLibWays = "v dyn"
   '' +
@@ -228,6 +230,10 @@ stdenv.mkDerivation (rec {
   # GHC is a bit confused on its cross terminology.
   # TODO(@sternenseemann): investigate coreutils dependencies and pass absolute paths
   preConfigure = ''
+    substituteInPlace ghc.mk \
+      --replace 'PACKAGES_STAGE0 += terminfo' "" \
+      --replace 'PACKAGES_STAGE1 += terminfo' ""
+
     for env in $(env | grep '^TARGET_' | sed -E 's|\+?=.*||'); do
       export "''${env#TARGET_}=''${!env}"
     done
