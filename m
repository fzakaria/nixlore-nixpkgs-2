From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-api-python-client: add missing dependency
Date: Tue, 12 Jan 2021 06:56:46 +0000
Message-ID: <109087.patch.0a72c763b61c@nixpkgs.nixlore.dev>
In-Reply-To: <109087@nixpkgs.nixlore.dev>
References: <109087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109087/commits/0a72c763b61ce87e33328b5897a7a56a357eea5f
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-api-python-client/default.nix   | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-api-python-client/default.nix b/pkgs/development/python-modules/google-api-python-client/default.nix
index 2f6508c062f7..854ec37a1e4a 100644
--- a/pkgs/development/python-modules/google-api-python-client/default.nix
+++ b/pkgs/development/python-modules/google-api-python-client/default.nix
@@ -1,6 +1,6 @@
 { lib, buildPythonPackage, fetchPypi
 , google-auth, google-auth-httplib2, google-api-core
-, httplib2, six, uritemplate, oauth2client }:
+, httplib2, six, uritemplate, oauth2client, setuptools }:
 
 buildPythonPackage rec {
   pname = "google-api-python-client";
@@ -16,7 +16,11 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     google-auth google-auth-httplib2 google-api-core
-    httplib2 six uritemplate oauth2client
+    httplib2 six uritemplate oauth2client setuptools
+  ];
+
+  pythonImportsCheck = [
+    "googleapiclient"
   ];
 
   meta = with lib; {
