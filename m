From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.django-storages: add changelog to meta
Date: Tue, 27 Dec 2022 01:33:46 +0000
Message-ID: <207897.patch.581f37593551@nixpkgs.nixlore.dev>
In-Reply-To: <207897@nixpkgs.nixlore.dev>
References: <207897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207897/commits/581f37593551a90ae2a95c8f868b00ff03e45226
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-storages/default.nix  | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-storages/default.nix b/pkgs/development/python-modules/django-storages/default.nix
index 97cb8a87d601..b49e983c1a73 100644
--- a/pkgs/development/python-modules/django-storages/default.nix
+++ b/pkgs/development/python-modules/django-storages/default.nix
@@ -1,6 +1,7 @@
-{ lib, buildPythonPackage, fetchPypi
+{ lib
+, buildPythonPackage
+, fetchPypi
 , django
-
 , azure-storage-blob
 , boto3
 , dropbox
@@ -15,10 +16,12 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-y63RXJCc63JH1P/FA/Eqm+w2mZ340L73wx5XF31RJog=";
+    hash = "sha256-y63RXJCc63JH1P/FA/Eqm+w2mZ340L73wx5XF31RJog=";
   };
 
-  propagatedBuildInputs = [ django ];
+  propagatedBuildInputs = [
+    django
+  ];
 
   preCheck = ''
     export DJANGO_SETTINGS_MODULE=tests.settings
@@ -27,6 +30,7 @@ buildPythonPackage rec {
       --replace 'test_accessed_time' 'dont_test_accessed_time' \
       --replace 'test_modified_time' 'dont_test_modified_time'
   '';
+
   checkInputs = [
     azure-storage-blob
     boto3
@@ -36,11 +40,14 @@ buildPythonPackage rec {
     paramiko
   ];
 
-  pythonImportsCheck = [ "storages" ];
+  pythonImportsCheck = [
+    "storages"
+  ];
 
   meta = with lib; {
     description = "Collection of custom storage backends for Django";
     homepage = "https://django-storages.readthedocs.io";
+    changelog = "https://github.com/jschneier/django-storages/blob/${version}/CHANGELOG.rst";
     license = licenses.bsd3;
     maintainers = with maintainers; [ mmai ];
   };
