From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ncompress: patch is no longer necessary since 4.2.4.6
Date: Thu, 18 Feb 2021 12:33:35 +0000
Message-ID: <113590.patch.4747d9ea9041@nixpkgs.nixlore.dev>
In-Reply-To: <113590@nixpkgs.nixlore.dev>
References: <113590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113590/commits/4747d9ea9041b34999755b55343a811c690648b9
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/ncompress/makefile.patch | 12 ------------
 1 file changed, 12 deletions(-)
 delete mode 100644 pkgs/tools/compression/ncompress/makefile.patch

diff --git a/pkgs/tools/compression/ncompress/makefile.patch b/pkgs/tools/compression/ncompress/makefile.patch
deleted file mode 100644
index 8669d5dd5dc7..000000000000
--- a/pkgs/tools/compression/ncompress/makefile.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -Naur ncompress-4.2.4.2.orig/Makefile.def ncompress-4.2.4.2/Makefile.def
---- ncompress-4.2.4.2.orig/Makefile.def	2007-09-06 22:28:42.000000000 -0500
-+++ ncompress-4.2.4.2/Makefile.def	2009-08-18 12:30:53.000000000 -0500
-@@ -31,7 +33,7 @@
- #	-DDEF_ERRNO=1				Define error (not defined in errno.h).
- #	-DMAXSEG_64K=1 -BITS=16		Support segment processsor like 80286.
- #
--options= $(CFLAGS) $(CPPFLAGS) -DUSERMEM=800000
-+options= $(CFLAGS) $(CPPFLAGS) -DUSERMEM=800000 -DNOFUNCDEF=1
- 
- # libary options
- LBOPT= $(LDFLAGS)
