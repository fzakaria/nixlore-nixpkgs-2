From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nikto: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:37:58 +0000
Message-ID: <601270.patch.c59e5fa86b01@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270/commits/c59e5fa86b010ebcfe59960f515323ad74571ee9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212113758.UbSsXP6H5q-WNDWtJP_XM9MNX0NOpwgH8jlPf4iSHlc@z>

---
 pkgs/by-name/ni/nikto/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nikto/package.nix b/pkgs/by-name/ni/nikto/package.nix
index 0cfc01d4d1115..6b7126547202d 100644
--- a/pkgs/by-name/ni/nikto/package.nix
+++ b/pkgs/by-name/ni/nikto/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   perlPackages,
   makeWrapper,
   installShellFiles,
@@ -18,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-jMbVJ35f1uPNQ7xmBnOhBMmh+u4Ewpd5GJFMg8ZKIxw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # Nikto searches its configuration file based on its current path
   # This fixes the current path regex for the wrapped executable.
   patches = [ ./nix-wrapper-fix.patch ];
@@ -39,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of utils/nikto-bulk.sh
     perlPackages.perl
     perlPackages.NetSSLeay
     perlPackages.JSON
