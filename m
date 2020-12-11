From: "S. Nordin Abouzahra" <abouzahra.9@wright.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] firefox: remove superfluous NIX_CFLAGS_COMPILE
Date: Fri, 11 Dec 2020 00:42:33 +0000
Message-ID: <106617.patch.c6f113a3f4bd@nixpkgs.nixlore.dev>
In-Reply-To: <106617@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617/commits/c6f113a3f4bdcd21aae126deaf0225b57352aaf2
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was added for nspr and nss back in the 55.0.3 to 56.0 upgrade. It
also served as a workaround for an undeclared gio-unix-2.0 dependency.
Sometime afterwards nspr was removed, leaving just the two. Since then,
upstream has added a declaration for gio-unix-2.0 (in FF62). As for the
nss include it seemingly has no purpose since current firefox builds
with it removed.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 70fde21823a3..d335313df7bb 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -186,11 +186,6 @@ buildStdenv.mkDerivation ({
     -rpath ${llvmPackages.libunwind.out}/lib
   '';
 
-  NIX_CFLAGS_COMPILE = toString [
-    "-I${glib.dev}/include/gio-unix-2.0"
-    "-I${nss_pkg.dev}/include/nss"
-  ];
-
   MACH_USE_SYSTEM_PYTHON = "1";
 
   postPatch = ''
