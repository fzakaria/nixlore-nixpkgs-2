From: "Jonas Madsen" <jmad17@student.aau.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archivebox: refactor and fix
Date: Tue, 08 Feb 2022 20:06:59 +0000
Message-ID: <158704.patch.fa756c83f3ab@nixpkgs.nixlore.dev>
In-Reply-To: <158704@nixpkgs.nixlore.dev>
References: <158704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158704/commits/fa756c83f3ab997149671b52b9282f5fcd5c86c3
X-GitHub-Login: Jonasmadsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Archivebox didnt build before but does now.
Refactor with packageOverrides
Update pkgs/applications/misc/archivebox/default.nix

Co-authored-by: Robert Schütz <github@dotlambda.de>
Update pkgs/applications/misc/archivebox/default.nix

Co-authored-by: Robert Schütz <github@dotlambda.de>
Update pkgs/applications/misc/archivebox/default.nix

Co-authored-by: Robert Schütz <github@dotlambda.de>
Update pkgs/applications/misc/archivebox/default.nix

Co-authored-by: Robert Schütz <github@dotlambda.de>
Update pkgs/applications/misc/archivebox/default.nix

Co-authored-by: Robert Schütz <github@dotlambda.de>
Update pkgs/applications/misc/archivebox/default.nix

Co-authored-by: Robert Schütz <github@dotlambda.de>
fetchPypi didn't exist in scope


don't use python3Packages.callPackage


Update pkgs/applications/misc/archivebox/default.nix

Co-authored-by: Robert Schütz <github@dotlambda.de>
Update pkgs/applications/misc/archivebox/default.nix

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/applications/misc/archivebox/default.nix | 38 ++++++++-----------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 16 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
index c5c7187f0139..b70cf4407501 100644
--- a/pkgs/applications/misc/archivebox/default.nix
+++ b/pkgs/applications/misc/archivebox/default.nix
@@ -1,42 +1,34 @@
 { lib
-, buildPythonApplication
-, fetchPypi
-, requests
-, mypy-extensions
-, django_3
-, django-extensions
-, dateparser
-, youtube-dl
-, python-crontab
-, croniter
-, w3lib
-, ipython
+, python3
 }:
 
 let
-  django_3' = django_3.overridePythonAttrs (old: rec {
-    pname = "Django";
-    version = "3.1.7";
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "sha256-Ms55Lum2oMu+w0ASPiKayfdl3/jCpK6SR6FLK6OjZac=";
+  python = python3.override {
+    packageOverrides = self: super: {
+      django = super.django_3.overridePythonAttrs (old: rec {
+        version = "3.1.7";
+        src = old.src.override {
+          inherit version;
+          sha256 = "sha256-Ms55Lum2oMu+w0ASPiKayfdl3/jCpK6SR6FLK6OjZac=";
+        };
+      });
     };
-  });
+  };
 in
 
-buildPythonApplication rec {
+python.pkgs.buildPythonApplication rec {
   pname = "archivebox";
   version = "0.6.2";
 
-  src = fetchPypi {
+  src = python.pkgs.fetchPypi {
     inherit pname version;
     sha256 = "sha256-zHty7lTra6yab9d0q3EqsPG3F+lrnZL6PjQAbL1A2NY=";
   };
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python.pkgs; [
     requests
     mypy-extensions
-    django_3'
+    django
     django-extensions
     dateparser
     youtube-dl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d37a6e8efb03..c7cd9b6e18b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1332,7 +1332,7 @@ with pkgs;
 
   ArchiSteamFarm = callPackage ../applications/misc/ArchiSteamFarm { };
 
-  archivebox = python3Packages.callPackage ../applications/misc/archivebox { };
+  archivebox = callPackage ../applications/misc/archivebox { };
 
   archivemount = callPackage ../tools/filesystems/archivemount { };
 
