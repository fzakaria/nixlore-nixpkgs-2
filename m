From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive.combine: add paperSize parameter for setting paper sizes
Date: Sat, 12 Aug 2023 19:44:58 +0000
Message-ID: <248768.patch.e19ba1c5dcdc@nixpkgs.nixlore.dev>
In-Reply-To: <248768@nixpkgs.nixlore.dev>
References: <248768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248768/commits/e19ba1c5dcdc2df4e1d0ae1483515cbb2a230cb0
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/texlive.section.md   | 23 +++++++++++++++++++
 .../tools/typesetting/tex/texlive/combine.nix | 22 +++++++++++++++++-
 2 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index a4c81daa54bb..1823259caae0 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -28,6 +28,29 @@ Since release 15.09 there is a new TeX Live packaging that lives entirely under
   }
   ```
 
+- To configure the default page size, pass `paperSize`:
+
+  ```nix
+  texlive.combine {
+    # inherit (texlive) whatever-you-want;
+    paperSize = "letter"; # a4 or letter
+  }
+  ```
+
+  The argument `paperSize` can also be an attribute set, specifying different page sizes for different programs:
+
+  ```nix
+  texlive.combine {
+    # inherit (texlive) whatever-you-want;
+    paperSize = {
+      "dvipdfmx" = "legal";
+      "psutils" = "letter";
+    };
+  }
+  ```
+
+  The full list of supported programs and paper sizes can be found in `$TEXMFROOT/tlpkg/TeXLive/TLPaper.pm`.
+
 - You can list packages e.g. by `nix repl`.
 
   ```ShellSession
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 8d4c2998d6d4..e1f4516075d8 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -5,10 +5,15 @@ args@{
                     || pkg.hasManpages or false)
 , extraName ? "combined"
 , extraVersion ? ""
+
+, paperSize ? null # "a4", "letter", or attribute set { context = letter"; dvipdfmx = "legal"; }
 , ...
 }:
+
+assert lib.assertMsg (with builtins; isNull paperSize || isString paperSize || isAttrs paperSize) "paperSize must be null, a string, or an attribute set";
+
 let
-  pkgSet = removeAttrs args [ "pkgFilter" "extraName" "extraVersion" ];
+  pkgSet = removeAttrs args [ "pkgFilter" "extraName" "extraVersion" "paperSize" ];
   pkgList = rec {
     combined = combinePkgs (lib.attrValues pkgSet);
     all = lib.filter pkgFilter combined;
@@ -68,6 +73,8 @@ let
     ];
   };
 
+  defaultPaperSize = if builtins.isString paperSize then paperSize else paperSize.default or null;
+
 in (buildEnv {
 
   inherit name;
@@ -240,6 +247,19 @@ in (buildEnv {
     echo "postaction install script for ${pkg.pname}: ''${postInterp:+$postInterp }$postaction install $TEXMFROOT"
     $postInterp "$TEXMFROOT/$postaction" install "$TEXMFROOT"
   '') (lib.filter (pkg: pkg ? postactionScript) pkgList.tlpkg)) +
+    # configure the paper size (must be run before creating the formats)
+  lib.optionalString (! builtins.isNull defaultPaperSize) ''
+    perl -I"$TEXMFROOT"/tlpkg -e "BEGIN { \$0 = 'TeXLive::TLPaper'; } use TeXLive::TLPaper; exit 1 if TeXLive::TLPaper::paper_all('$TEXMFSYSCONFIG','${defaultPaperSize}') != \$F_OK;"
+  '' +
+  lib.optionalString (builtins.isAttrs paperSize) (lib.concatMapStrings (
+    prg: ''
+      perl -I"$TEXMFROOT"/tlpkg -e "BEGIN { \$0 = 'TeXLive::TLPaper'; } use TeXLive::TLPaper; exit 1 if TeXLive::TLPaper::do_paper('${prg}','$TEXMFSYSCONFIG','${paperSize.${prg}}') != \$F_OK;"
+    ''
+  ) (builtins.attrNames (builtins.removeAttrs paperSize [ "default" ]))) +
+    # TeXLive::TLPaper does not run mktexlsr but delegates it to tlmgr
+  lib.optionalString (! builtins.isNull paperSize) ''
+    mktexlsr "$TEXMFSYSCONFIG"
+  '' +
     # generate formats
   ''
     # many formats still ignore SOURCE_DATE_EPOCH even when FORCE_SOURCE_DATE=1
