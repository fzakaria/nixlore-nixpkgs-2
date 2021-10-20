From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imgbrd-grabber: 7.5.1 -> 7.6.2
Date: Wed, 20 Oct 2021 14:57:24 +0000
Message-ID: <142372.patch.71f7a9cf2774@nixpkgs.nixlore.dev>
In-Reply-To: <142372@nixpkgs.nixlore.dev>
References: <142372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142372/commits/71f7a9cf2774fffbd6eb19729f6db46c9f689dcc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/imgbrd-grabber/default.nix       | 30 +++++++++----------
 .../variableToString-instantiation.patch      | 14 +++++++++
 2 files changed, 29 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/applications/graphics/imgbrd-grabber/variableToString-instantiation.patch

diff --git a/pkgs/applications/graphics/imgbrd-grabber/default.nix b/pkgs/applications/graphics/imgbrd-grabber/default.nix
index e9f415f722dc..e9a94d65d78a 100644
--- a/pkgs/applications/graphics/imgbrd-grabber/default.nix
+++ b/pkgs/applications/graphics/imgbrd-grabber/default.nix
@@ -2,11 +2,12 @@
 , cmake
 , fetchFromGitHub
 , wrapQtAppsHook
+, qscintilla
+, qtnetworkauth
 , qtmultimedia
 , qttools
 , qtscript
 , qtdeclarative
-, qtnetworkauth
 , qtbase
 , autogen
 , automake
@@ -21,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "imgbrd-grabber";
-  version = "7.5.1";
+  version = "7.6.2";
 
   src = fetchFromGitHub {
     owner = "Bionus";
     repo = "imgbrd-grabber";
     rev = "v${version}";
-    sha256 = "sha256-40JCdtRhAQpz2lBGmYh2MgA9rRzHmOZx7lWW0IbfjP4=";
+    sha256 = "06vgkwpk951fywwfcsw6p3nqsaa7yiaxfi5nrbd6z9y0vifgln90";
     fetchSubmodules = true;
   };
 
@@ -39,11 +40,13 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    # This causes a segfault for reasons unknown, leave it disabled for now
+    # qscintilla
+    qtnetworkauth
     qtmultimedia
     qtbase
     qtdeclarative
     qttools
-    qtnetworkauth
     nodejs
     cmake
     wrapQtAppsHook
@@ -51,16 +54,9 @@ stdenv.mkDerivation rec {
 
   extraOutputsToLink = [ "doc" ];
 
-  postPatch = ''
-    # the package.sh script provides some install helpers
-    # using this might make it easier to maintain/less likely for the
-    # install phase to fail across version bumps
-    patchShebangs ./scripts/package.sh
-
-    # ensure the script uses the rsync package from nixpkgs
-    substituteInPlace ../scripts/package.sh --replace "rsync" "${rsync}/bin/rsync"
-
+  patches = [ ./variableToString-instantiation.patch ];
 
+  postPatch = ''
     # the npm build step only runs typescript
     # run this step directly so it doesn't try and fail to download the unnecessary node_modules, etc.
     substituteInPlace ./sites/CMakeLists.txt --replace "npm install" "npm run build"
@@ -71,7 +67,11 @@ stdenv.mkDerivation rec {
     # link the catch2 sources from nixpkgs
     ln -sf ${catch2.src} tests/src/vendor/catch
 
-    sed "s|strict\": true|strict\": false|g" -i ./sites/tsconfig.json
+    # With recently released TypeScript v4.4, catch variables are now of type
+    # 'unknown' instead of 'any'.
+    for f in sites/*/*.ts ; do
+      substituteInPlace "$f" --replace "catch (e)" "catch (e: any)"
+    done
   '';
 
   postInstall = ''
@@ -94,6 +94,6 @@ stdenv.mkDerivation rec {
     description = "Very customizable imageboard/booru downloader with powerful filenaming features";
     license = licenses.asl20;
     homepage = "https://bionus.github.io/imgbrd-grabber/";
-    maintainers = [ maintainers.evanjs ];
+    maintainers = with maintainers; [ evanjs interruptinuse ];
   };
 }
diff --git a/pkgs/applications/graphics/imgbrd-grabber/variableToString-instantiation.patch b/pkgs/applications/graphics/imgbrd-grabber/variableToString-instantiation.patch
new file mode 100644
index 000000000000..2ed3bc32b831
--- /dev/null
+++ b/pkgs/applications/graphics/imgbrd-grabber/variableToString-instantiation.patch
@@ -0,0 +1,14 @@
+diff --git a/src/lib/src/filename/filename-execution-visitor.cpp b/src/lib/src/filename/filename-execution-visitor.cpp
+index c0c666c1..6b2d338c 100644
+--- a/lib/src/filename/filename-execution-visitor.cpp
++++ b/lib/src/filename/filename-execution-visitor.cpp
+@@ -213,6 +213,9 @@ QString FilenameExecutionVisitor::variableToString(const QString &name, T val, c
+ 		: QString::number(val);
+ }
+ 
++template
++QString FilenameExecutionVisitor::variableToString<int>(const QString &name, int val, const QMap<QString, QString> &options);
++
+ QString FilenameExecutionVisitor::variableToString(const QString &name, QStringList val, const QMap<QString, QString> &options)
+ {
+ 	// Count
