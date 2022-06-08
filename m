From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fxload: use a fork which supports fx3
Date: Wed, 08 Jun 2022 04:11:35 +0000
Message-ID: <176839.patch.c38b281859c7@nixpkgs.nixlore.dev>
In-Reply-To: <176839@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839/commits/c38b281859c7a6da4199fd17fffbaa2f3c088451
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/fxload/default.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/fxload/default.nix b/pkgs/os-specific/linux/fxload/default.nix
index 8c1a778ec8bf..376950321b0c 100644
--- a/pkgs/os-specific/linux/fxload/default.nix
+++ b/pkgs/os-specific/linux/fxload/default.nix
@@ -1,21 +1,19 @@
-{lib, stdenv, fetchurl}:
+{lib, stdenv, fetchgit}:
 
 stdenv.mkDerivation rec {
   pname = "fxload";
-  version = "2002.04.11";
+  version = "unstable-2013-01-03";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/linux-hotplug/fxload-${lib.replaceStrings ["."] ["_"] version}.tar.gz";
-    sha256 = "1hql93bp3dxrv1p67nc63xsbqwljyynm997ysldrc3n9ifi6s48m";
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/fx3load/code.git";
+    rev = "31e12677df5d4ab0fdd38c8e47fe5fde82fd4b85";
+    sha256 = "sha256-aHG0fBXhglPk5z8CVhuNefkQbJuicEBf1/zx2vh2F+8=";
   };
 
-  patches = [
-    # Will be needed after linux-headers is updated to >= 2.6.21.
-    (fetchurl {
-      url = "http://sources.gentoo.org/viewcvs.py/*checkout*/gentoo-x86/sys-apps/fxload/files/fxload-20020411-linux-headers-2.6.21.patch?rev=1.1";
-      sha256 = "0ij0c8nr1rbyl5wmyv1cklhkxglvsqz32h21cjw4bjm151kgmk7p";
-    })
-  ];
+  # the source repository contains build debris
+  postPatch = ''
+    make clean
+  '';
 
   preBuild = ''
     substituteInPlace Makefile --replace /usr /
