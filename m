From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniupnpc: drop obsolete FreeBSD patch
Date: Tue, 17 Jan 2023 19:58:30 +0000
Message-ID: <211279.patch.b6e3185a5db5@nixpkgs.nixlore.dev>
In-Reply-To: <211279@nixpkgs.nixlore.dev>
References: <211279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211279/commits/b6e3185a5db5e4e231cbfaf8a500bbb4ce44afd5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't apply.  Tested build still works by building
pkgsCross.x86_64-freebsd.miniupnpc from x86_64-linux.
---
 pkgs/tools/networking/miniupnpc/default.nix   |  2 --
 pkgs/tools/networking/miniupnpc/freebsd.patch | 11 -----------
 2 files changed, 13 deletions(-)
 delete mode 100644 pkgs/tools/networking/miniupnpc/freebsd.patch

diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
index 4a11226af02c..80b199b922c0 100644
--- a/pkgs/tools/networking/miniupnpc/default.nix
+++ b/pkgs/tools/networking/miniupnpc/default.nix
@@ -15,8 +15,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  patches = lib.optional stdenv.isFreeBSD ./freebsd.patch;
-
   doCheck = !stdenv.isFreeBSD;
 
   makeFlags = [ "PREFIX=$(out)" ];
diff --git a/pkgs/tools/networking/miniupnpc/freebsd.patch b/pkgs/tools/networking/miniupnpc/freebsd.patch
deleted file mode 100644
index 42ae85a8e6b1..000000000000
--- a/pkgs/tools/networking/miniupnpc/freebsd.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/minihttptestserver.c b/minihttptestserver.c
-index bbfdac3..a43999d 100644
---- a/minihttptestserver.c
-+++ b/minihttptestserver.c
-@@ -1,3 +1,6 @@
-+#ifndef INADDR_LOOPBACK
-+#define INADDR_LOOPBACK         0x7f000001
-+#endif
- /* $Id: minihttptestserver.c,v 1.17 2015/02/06 10:31:19 nanard Exp $ */
-  /* Project : miniUPnP
-    * Author : Thomas Bernard
