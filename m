From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] texlive: extract patches specific to texlive-2022 into stable.nix
Date: Wed, 07 Jun 2023 01:36:56 +0000
Message-ID: <236382.patch.5506618237a6@nixpkgs.nixlore.dev>
In-Reply-To: <236382@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382/commits/5506618237a66b95a3c0a9965488a94c36470550
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix    | 17 ---------
 pkgs/tools/typesetting/tex/texlive/stable.nix | 36 ++++++++++++++++++-
 .../tex/texlive/tlpdb-overrides.nix           |  7 ----
 3 files changed, 35 insertions(+), 25 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index fefaa8cdffe7..5c5410e0e6ed 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -96,12 +96,6 @@ core = stdenv.mkDerivation rec {
     perl
   ];
 
-  patches = [
-    # Fix implicit `int` on `main`, which results in an error when building with clang 16.
-    # This is fixed upstream and can be dropped with the 2023 release.
-    ./fix-implicit-int.patch
-  ];
-
   hardeningDisable = [ "format" ];
 
   preConfigure = ''
@@ -206,14 +200,6 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
       url = "https://bugs.debian.org/cgi-bin/bugreport.cgi?att=1;bug=1009196;filename=reproducible_exception_strings.patch;msg=5";
       sha256 = "sha256-RNZoEeTcWnrLaltcYrhNIORh42fFdwMzBfxMRWVurbk=";
     })
-    # fixes a security-issue in luatex that allows arbitrary code execution even with shell-escape disabled, see https://tug.org/~mseven/luatex.html
-    (fetchpatch {
-      name = "CVE-2023-32700.patch";
-      url = "https://tug.org/~mseven/luatex-files/2022/patch";
-      hash = "sha256-o9ENLc1ZIIOMX6MdwpBIgrR/Jdw6tYLmAyzW8i/FUbY=";
-      excludes = [  "build.sh" ];
-      stripLen = 1;
-    })
     # Fixes texluajitc crashes on aarch64, backport of the upstream fix
     # https://github.com/LuaJIT/LuaJIT/commit/e9af1abec542e6f9851ff2368e7f196b6382a44c
     # to the version vendored by texlive (2.1.0-beta3)
@@ -224,9 +210,6 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
       stripLen = 1;
       extraPrefix = "libs/luajit/LuaJIT-src/";
     })
-    # Fix implicit `int` on `main`, which results in an error when building with clang 16.
-    # This is fixed upstream and can be dropped with the 2023 release.
-    ./fix-implicit-int.patch
   ];
 
   hardeningDisable = [ "format" ];
diff --git a/pkgs/tools/typesetting/tex/texlive/stable.nix b/pkgs/tools/typesetting/tex/texlive/stable.nix
index 96c0221372ce..476884d7498a 100644
--- a/pkgs/tools/typesetting/tex/texlive/stable.nix
+++ b/pkgs/tools/typesetting/tex/texlive/stable.nix
@@ -44,7 +44,41 @@ let
       };
     };
 
-  f = x: applyOverScope compatFixups (callPackage ./. x);
+  f = x: applyOverScope compatFixups ((callPackage ./. x).overrideScope (self: super: {
+    bin = super.bin // {
+      core = super.bin.core.overrideAttrs (olds: {
+        patches = (olds.patches or []) ++ [
+          # Fix implicit `int` on `main`, which results in an error when building with clang 16.
+          # This is fixed upstream and can be dropped with the 2023 release.
+          ./fix-implicit-int.patch
+        ];
+      });
+
+      core-big = super.bin.core-big.overrideAttrs (olds: {
+        patches = (olds.patches or []) ++ [
+          # fixes a security-issue in luatex that allows arbitrary code execution even with shell-escape disabled, see https://tug.org/~mseven/luatex.html
+          (fetchpatch {
+            name = "CVE-2023-32700.patch";
+            url = "https://tug.org/~mseven/luatex-files/2022/patch";
+            hash = "sha256-o9ENLc1ZIIOMX6MdwpBIgrR/Jdw6tYLmAyzW8i/FUbY=";
+            excludes = [  "build.sh" ];
+            stripLen = 1;
+          })
+          # Fix implicit `int` on `main`, which results in an error when building with clang 16.
+          # This is fixed upstream and can be dropped with the 2023 release.
+          ./fix-implicit-int.patch
+        ];
+      });
+    };
+
+    pkgs = super.pkgs.override (old: lib.recursiveUpdate old {
+      # tlpdb lists license as "unknown", but the README says lppl13: http://mirrors.ctan.org/language/arabic/arabi-add/README
+      arabi-add.license = [  "lppl13c" ];
+      # tlpdb lists license as "noinfo", but it's gpl3: https://github.com/luigiScarso/context-npp
+      npp-for-context.license = [  "gpl3Only" ];
+    });
+  }));
+
 
 # This construction ensures that the compat fixups are also applied when .override is used
 in applyOverScope compatFixups (lib.makeOverridable f args)
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
index f1329c644170..659ca7b2be4b 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
@@ -339,13 +339,6 @@ in lib.recursiveUpdate orig rec {
 
   #### misc
 
-  # tlpdb lists license as "unknown", but the README says lppl13: http://mirrors.ctan.org/language/arabic/arabi-add/README
-  arabi-add.license = [  "lppl13c" ];
-
-  # TODO: remove this when updating to texlive-2023, npp-for-context is no longer in texlive
-  # tlpdb lists license as "noinfo", but it's gpl3: https://github.com/luigiScarso/context-npp
-  npp-for-context.license = [  "gpl3Only" ];
-
   texdoc = {
     extraRevision = "-tlpdb${toString tlpdbVersion.revision}";
     extraVersion = "-tlpdb-${toString tlpdbVersion.revision}";
