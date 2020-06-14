From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqldiff: init at 3.32.2
Date: Sun, 14 Jun 2020 09:01:41 +0000
Message-ID: <90299.patch.3e4feef9c9a6@nixpkgs.nixlore.dev>
In-Reply-To: <90299@nixpkgs.nixlore.dev>
References: <90299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90299/commits/3e4feef9c9a6232a7551bbd72fb6afcb31fda931
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/sqlite/analyzer.nix |  4 +--
 pkgs/development/libraries/sqlite/default.nix |  2 +-
 pkgs/development/libraries/sqlite/sqldiff.nix | 31 +++++++++++++++++++
 pkgs/development/libraries/sqlite/version.nix |  1 +
 pkgs/top-level/all-packages.nix               |  2 ++
 5 files changed, 37 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/sqlite/sqldiff.nix
 create mode 100644 pkgs/development/libraries/sqlite/version.nix

diff --git a/pkgs/development/libraries/sqlite/analyzer.nix b/pkgs/development/libraries/sqlite/analyzer.nix
index cf8a9aaa7326..c903115567a5 100644
--- a/pkgs/development/libraries/sqlite/analyzer.nix
+++ b/pkgs/development/libraries/sqlite/analyzer.nix
@@ -6,9 +6,9 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sqlite-analyzer";
-  version = "3.32.2";
+  version = import ./version.nix;
 
-  src = assert version == sqlite.version; fetchurl {
+  src = fetchurl {
     url = "https://sqlite.org/2020/sqlite-src-${archiveVersion version}.zip";
     sha256 = "1jqhs896cvp9l399mjpbv1x2qbfvq875l1vrgnl3zc4ffdjxs9z0";
   };
diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 35d3d062ab78..37a058c76e6c 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -10,7 +10,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sqlite";
-  version = "3.32.2";
+  version = import ./version.nix;
 
   # NB! Make sure to update analyzer.nix src (in the same directory).
   src = fetchurl {
diff --git a/pkgs/development/libraries/sqlite/sqldiff.nix b/pkgs/development/libraries/sqlite/sqldiff.nix
new file mode 100644
index 000000000000..021e60e7c079
--- /dev/null
+++ b/pkgs/development/libraries/sqlite/sqldiff.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, unzip, tcl }:
+
+let
+  archiveVersion = import ./archive-version.nix stdenv.lib;
+in
+
+stdenv.mkDerivation rec {
+  pname = "sqldiff";
+  version = import ./version.nix;
+
+  src = fetchurl {
+    url = "https://sqlite.org/2020/sqlite-src-${archiveVersion version}.zip";
+    sha256 = "0n7f3w59gr80s6k4l5a9bp2s97dlfapfbhb3qdhak6axhn127p7j";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [ tcl ];
+
+  makeFlags = [ "sqldiff" ];
+
+  installPhase = "install -Dt $out/bin sqldiff";
+
+  meta = with stdenv.lib; {
+    description = "A command-line utility program that displays the differences between SQLite databases";
+    downloadPage = "http://sqlite.org/download.html";
+    homepage = "https://www.sqlite.org";
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ markus1189 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/sqlite/version.nix b/pkgs/development/libraries/sqlite/version.nix
new file mode 100644
index 000000000000..df40833ce403
--- /dev/null
+++ b/pkgs/development/libraries/sqlite/version.nix
@@ -0,0 +1 @@
+"3.32.2"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 268e81492e29..1d6540ca59a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14912,6 +14912,8 @@ in
 
   sqlite-analyzer = lowPrio (callPackage ../development/libraries/sqlite/analyzer.nix { });
 
+  sqldiff = lowPrio (callPackage ../development/libraries/sqlite/sqldiff.nix { });
+
   sqlar = callPackage ../development/libraries/sqlite/sqlar.nix { };
 
   sqlite-interactive = appendToName "interactive" (sqlite.override { interactive = true; }).bin;
