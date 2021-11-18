From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clang-analyzer: fix darwin build
Date: Thu, 18 Nov 2021 18:00:18 +0000
Message-ID: <146517.patch.e440b76acc52@nixpkgs.nixlore.dev>
In-Reply-To: <146517@nixpkgs.nixlore.dev>
References: <146517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146517/commits/e440b76acc52171eaf8a6b3b4ab54bff2e08ef33
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...scan-build-to-use-NIX_CFLAGS_COMPILE.patch | 34 +++++++++++++++++++
 .../tools/analysis/clang-analyzer/default.nix | 17 +++++++---
 2 files changed, 47 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/tools/analysis/clang-analyzer/0001-LLVM12-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch

diff --git a/pkgs/development/tools/analysis/clang-analyzer/0001-LLVM12-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch b/pkgs/development/tools/analysis/clang-analyzer/0001-LLVM12-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch
new file mode 100644
index 000000000000..f3af325313c1
--- /dev/null
+++ b/pkgs/development/tools/analysis/clang-analyzer/0001-LLVM12-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch
@@ -0,0 +1,34 @@
+From 40239d92957f1969652cdd41d6d2749c41ac4338 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Fri, 31 Jul 2020 09:22:03 +0100
+Subject: [PATCH] [PATCH] Fix scan-build to use NIX_CFLAGS_COMPILE
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
+---
+ tools/scan-build/libexec/ccc-analyzer | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/tools/scan-build/libexec/ccc-analyzer b/tools/scan-build/libexec/ccc-analyzer
+index 800f38b5..0fb50fb3 100755
+--- a/tools/scan-build/libexec/ccc-analyzer
++++ b/tools/scan-build/libexec/ccc-analyzer
+@@ -246,6 +246,14 @@ sub Analyze {
+       push @Args, "-target", $AnalyzerTarget;
+     }
+ 
++    # Add Nix flags to analysis
++    if (defined $ENV{'NIX_CFLAGS_COMPILE'}) {
++      my @nixArgs = split(/\s+/, $ENV{'NIX_CFLAGS_COMPILE'});
++      foreach my $nixArg (@nixArgs) {
++        push @Args, $nixArg;
++      }
++    }
++
+     my $AnalysisArgs = GetCCArgs($HtmlDir, "--analyze", \@Args);
+     @CmdArgs = @$AnalysisArgs;
+   }
+-- 
+2.27.0
diff --git a/pkgs/development/tools/analysis/clang-analyzer/default.nix b/pkgs/development/tools/analysis/clang-analyzer/default.nix
index 46e04aaf389f..3987afc1f1ef 100644
--- a/pkgs/development/tools/analysis/clang-analyzer/default.nix
+++ b/pkgs/development/tools/analysis/clang-analyzer/default.nix
@@ -1,10 +1,17 @@
 { lib, stdenv, fetchurl, clang, llvmPackages, perl, makeWrapper, python3 }:
 
+let
+  isLLVM13OrLater = lib.versionAtLeast llvmPackages.clang.version "13.0";
+in
 stdenv.mkDerivation rec {
   pname = "clang-analyzer";
   inherit (llvmPackages.clang-unwrapped) src version;
 
-  patches = [ ./0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch ];
+  patches =
+    if isLLVM13OrLater
+    then [ ./0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch ]
+    else [ ./0001-LLVM12-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch ];
+
   buildInputs = [ clang llvmPackages.clang perl python3 ];
   nativeBuildInputs = [ makeWrapper ];
 
@@ -12,9 +19,11 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/share/scan-view $out/bin
-    cp -R clang/tools/scan-view/share/* $out/share/scan-view
-    cp -R clang/tools/scan-view/bin/* $out/bin/scan-view
-    cp -R clang/tools/scan-build/* $out
+    ${lib.optionalString isLLVM13OrLater "pushd clang"}
+    cp -R tools/scan-view/share/* $out/share/scan-view
+    cp -R tools/scan-view/bin/* $out/bin/scan-view
+    cp -R tools/scan-build/* $out
+    ${lib.optionalString isLLVM13OrLater "popd"}
 
     rm $out/bin/*.bat $out/libexec/*.bat $out/CMakeLists.txt
 
