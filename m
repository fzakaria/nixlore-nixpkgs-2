From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] singular: run docbuild in parallel
Date: Fri, 13 May 2022 14:50:35 +0000
Message-ID: <172870.patch.d424101738b9@nixpkgs.nixlore.dev>
In-Reply-To: <172870@nixpkgs.nixlore.dev>
References: <172870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172870/commits/d424101738b96b06e132c56666d376587f2687f0
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/singular/default.nix         |  2 ++
 .../math/singular/parallel-docbuild.patch     | 23 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/science/math/singular/parallel-docbuild.patch

diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
index aad3eaf529a0..43f1d7de23cc 100644
--- a/pkgs/applications/science/math/singular/default.nix
+++ b/pkgs/applications/science/math/singular/default.nix
@@ -59,6 +59,8 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
+  patches = [ ./parallel-docbuild.patch ];
+
   # For reference (last checked on commit 75f460d):
   # https://github.com/Singular/Singular/blob/spielwiese/doc/Building-Singular-from-source.md
   # https://github.com/Singular/Singular/blob/spielwiese/doc/external-packages-dynamic-modules.md
diff --git a/pkgs/applications/science/math/singular/parallel-docbuild.patch b/pkgs/applications/science/math/singular/parallel-docbuild.patch
new file mode 100644
index 000000000000..36d7c730cb44
--- /dev/null
+++ b/pkgs/applications/science/math/singular/parallel-docbuild.patch
@@ -0,0 +1,23 @@
+diff --git a/doc/Makefile.am b/doc/Makefile.am
+index 626017bf9..91e525c12 100644
+--- a/doc/Makefile.am
++++ b/doc/Makefile.am
+@@ -177,15 +177,15 @@ clean-local:
+ 	/bin/rm -f plural.tex letterplace.tex plulibs.tex sca.tex pyobject.tex
+ 
+ all-local:
+-	$(MAKE) -j1 -f Makefile-docbuild all
++	$(MAKE) -f Makefile-docbuild all
+ 
+ singular.info:
+-	$(MAKE) -j1 -f Makefile-docbuild $@
++	$(MAKE) -f Makefile-docbuild $@
+ 
+ if ENABLE_DOC_BUILD
+ EXTRA_DIST += doc.tbz2
+ doc.tbz2:
+-	$(MAKE) -j1 -f Makefile-docbuild singular.info html
++	$(MAKE) -f Makefile-docbuild singular.info html
+ 	chmod -R a+rX singular.info html
+ 	$(AMTAR) jcf $@ singular.info html
+ dist-hook:
