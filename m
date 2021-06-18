From: "David Arnold" <dgx.arnold@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc: add useful patch for nixos manual transformation to CommonMark
Date: Fri, 18 Jun 2021 19:09:41 +0000
Message-ID: <127391.patch.e719316d8ef3@nixpkgs.nixlore.dev>
In-Reply-To: <127391@nixpkgs.nixlore.dev>
References: <127391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127391/commits/e719316d8ef3b5fbec131fc902ee8f36ffb2dc7b
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: https://github.com/jgm/pandoc/pull/7389

for full details.

@jtojnar
---
 .../haskell-modules/configuration-common.nix  |  7 +++--
 .../patches/pandoc-preserve-xrefs.patch       | 31 +++++++++++++++++++
 2 files changed, 35 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/pandoc-preserve-xrefs.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0d9d65af01c1..01a955e3f49b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1549,6 +1549,10 @@ self: super: {
     http-client = self.http-client_0_7_8;
   });
 
+  # https://github.com/jgm/pandoc/pull/7389
+  # https://github.com/jgm/pandoc/issues/7163
+  pandoc = appendPatch (dontCheck super.pandoc) ./patches/pandoc-preserve-xrefs.patch;
+
   # 2020-12-06: Restrictive upper bounds w.r.t. pandoc-types (https://github.com/owickstrom/pandoc-include-code/issues/27)
   pandoc-include-code = doJailbreak super.pandoc-include-code;
 
@@ -1675,9 +1679,6 @@ self: super: {
   # test suite doesn't compile anymore due to changed hunit/tasty APIs
   fullstop = dontCheck super.fullstop;
 
-  # https://github.com/jgm/pandoc/issues/7163
-  pandoc = dontCheck super.pandoc;
-
   # * doctests don't work without cabal
   #   https://github.com/noinia/hgeometry/issues/132
   # * Too strict version bound on vector-builder
diff --git a/pkgs/development/haskell-modules/patches/pandoc-preserve-xrefs.patch b/pkgs/development/haskell-modules/patches/pandoc-preserve-xrefs.patch
new file mode 100644
index 000000000000..23dc4a33e0fd
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/pandoc-preserve-xrefs.patch
@@ -0,0 +1,31 @@
+From 88f99ed2df748406b268bb2d9ba230fbe9b19707 Mon Sep 17 00:00:00 2001
+From: Jan Tojnar <jtojnar@gmail.com>
+Date: Thu, 17 Jun 2021 23:14:08 +0200
+Subject: [PATCH] DocBook reader: Preserve callouts and xrefs in code
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+When converting DocBook documents like https://github.com/NixOS/nixpkgs/blob/c06cb69ca0dc02b37e27104ac8415c3cab173328/nixos/modules/programs/plotinus.xml#L27, these need to be dealt with manually, or too much information will be lost.
+
+Ideally, the AST would support rich code blocks and the dumbing down would be handled in writers but until then, let’s preserve the elements verbatim.
+---
+ src/Text/Pandoc/Readers/DocBook.hs | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/src/Text/Pandoc/Readers/DocBook.hs b/src/Text/Pandoc/Readers/DocBook.hs
+index 6ac1c99f92b..95c6839f832 100644
+--- a/src/Text/Pandoc/Readers/DocBook.hs
++++ b/src/Text/Pandoc/Readers/DocBook.hs
+@@ -1076,7 +1076,10 @@ strContentRecursive = strContent .
+   (\e' -> e'{ elContent = map elementToStr $ elContent e' })
+ 
+ elementToStr :: Content -> Content
+-elementToStr (Elem e') = Text $ CData CDataText (strContentRecursive e') Nothing
++elementToStr (Elem e') =
++  case qName (elName e') of
++        n | n == "xref" || n == "co" -> Text $ CData CDataText (showElement e') Nothing
++        _ -> Text $ CData CDataText (strContentRecursive e') Nothing
+ elementToStr x = x
+ 
+ parseInline :: PandocMonad m => Content -> DB m Inlines
