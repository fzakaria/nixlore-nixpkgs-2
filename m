From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Refactor: gpl3 -> gpl3Plus, improve imports
Date: Mon, 18 Oct 2021 15:54:11 +0000
Message-ID: <142098.patch.f1e5d3d84a70@nixpkgs.nixlore.dev>
In-Reply-To: <142098@nixpkgs.nixlore.dev>
References: <142098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142098/commits/f1e5d3d84a70f39701bde8fd7a3914beefcef021
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/barman/default.nix | 29 ++++++++++-------------------
 pkgs/top-level/all-packages.nix    |  2 +-
 2 files changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
index e628396a896a..a49d2606f2d6 100644
--- a/pkgs/tools/misc/barman/default.nix
+++ b/pkgs/tools/misc/barman/default.nix
@@ -1,19 +1,11 @@
-{ buildPythonApplication
-, fetchFromGitHub
+{ fetchFromGitHub
 , lib
-, mock
-, pytest
-, pytest-runner
-, python-dateutil
-, argcomplete
-, argh
-, azure-identity
-, azure-storage-blob
-, psycopg2
-, boto3
+, python39Packages
 }:
-
-buildPythonApplication rec {
+let 
+  pythonPackages = python39Packages;
+in
+pythonPackages.buildPythonApplication rec {
   pname = "barman";
   version = "2.15";
 
@@ -24,13 +16,12 @@ buildPythonApplication rec {
     sha256 = "127cqndg0405rad9jzba1mfhpqmyfa3kx16w345kd4n822w17ak9";
   };
 
-  checkInputs = [
+  checkInputs = with pythonPackages; [ 
     mock
-    pytest
-    pytest-runner
+    pytestCheckHook 
   ];
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with pythonPackages; [
     argcomplete
     argh
     azure-identity
@@ -44,7 +35,7 @@ buildPythonApplication rec {
     homepage = "https://www.pgbarman.org/";
     description = "Backup and Recovery Manager for PostgreSQL";
     maintainers = with maintainers; [ freezeboy ];
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44114d7a98f5..56d149a18892 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1414,7 +1414,7 @@ with pkgs;
 
   automirror = callPackage ../tools/misc/automirror { };
 
-  barman = python39Packages.callPackage ../tools/misc/barman { };
+  barman = callPackage ../tools/misc/barman { };
 
   base16-universal-manager = callPackage ../applications/misc/base16-universal-manager { };
 
