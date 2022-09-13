From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] git: include info documentation in doc output
Date: Tue, 13 Sep 2022 13:47:37 +0000
Message-ID: <191071.patch.087b3b375585@nixpkgs.nixlore.dev>
In-Reply-To: <191071@nixpkgs.nixlore.dev>
References: <191071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191071/commits/087b3b375585a585923dab2a4861264dbabfd8af
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Including gitman.info, which is not broken (anymore?) and is useful.

Motivated by Magit:
https://magit.vc/manual/magit/How-to-install-the-gitman-info-manual_003f.html
---
 .../git-and-tools/git/default.nix             |  6 +++--
 .../git-and-tools/git/docbook2texi.patch      | 25 +------------------
 2 files changed, 5 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 95327f31ddcd..576dbbeb996b 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -144,6 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
   #          We need many of these files during the installCheckPhase.
 
   installFlags = [ "NO_INSTALL_HARDLINKS=1" ];
+  outputInfo = "doc";
 
   preInstall = (lib.optionalString osxkeychainSupport ''
     mkdir -p $out/bin
@@ -252,8 +253,9 @@ stdenv.mkDerivation (finalAttrs: {
       '')
 
    + lib.optionalString withManual ''# Install man pages
-       make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES PERL_PATH="${buildPackages.perl}/bin/perl" cmd-list.made install install-html \
-         -C Documentation ''
+       make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES infodir=$doc/share/info PERL_PATH="${buildPackages.perl}/bin/perl" cmd-list.made install install-html install-info \
+         -C Documentation
+       ''
 
    + (if guiSupport then ''
        # Wrap Tcl/Tk programs
diff --git a/pkgs/applications/version-management/git-and-tools/git/docbook2texi.patch b/pkgs/applications/version-management/git-and-tools/git/docbook2texi.patch
index f8f8ab86a9ce..7056efd51d53 100644
--- a/pkgs/applications/version-management/git-and-tools/git/docbook2texi.patch
+++ b/pkgs/applications/version-management/git-and-tools/git/docbook2texi.patch
@@ -1,6 +1,4 @@
-This patch does two things: (1) use the right name for `docbook2texi',
-and (2) make sure `gitman.info' isn't produced since it's broken (duplicate
-node names).
+This patch uses the right name for `docbook2texi'.
 
 diff --git a/Documentation/Makefile b/Documentation/Makefile
 index 26a2342bea..ceccd67ebb 100644
@@ -15,24 +13,3 @@ index 26a2342bea..ceccd67ebb 100644
  DBLATEX = dblatex
  ASCIIDOC_DBLATEX_DIR = /etc/asciidoc/dblatex
  DBLATEX_COMMON = -p $(ASCIIDOC_DBLATEX_DIR)/asciidoc-dblatex.xsl -s $(ASCIIDOC_DBLATEX_DIR)/asciidoc-dblatex.sty
-@@ -250,7 +250,7 @@ man1: $(DOC_MAN1)
- man5: $(DOC_MAN5)
- man7: $(DOC_MAN7)
- 
--info: git.info gitman.info
-+info: git.info
- 
- pdf: user-manual.pdf
- 
-@@ -266,10 +266,9 @@ install-man: man
- 
- install-info: info
- 	$(INSTALL) -d -m 755 $(DESTDIR)$(infodir)
--	$(INSTALL) -m 644 git.info gitman.info $(DESTDIR)$(infodir)
-+	$(INSTALL) -m 644 git.info $(DESTDIR)$(infodir)
- 	if test -r $(DESTDIR)$(infodir)/dir; then \
- 	  $(INSTALL_INFO) --info-dir=$(DESTDIR)$(infodir) git.info ;\
--	  $(INSTALL_INFO) --info-dir=$(DESTDIR)$(infodir) gitman.info ;\
- 	else \
- 	  echo "No directory found in $(DESTDIR)$(infodir)" >&2 ; \
- 	fi
