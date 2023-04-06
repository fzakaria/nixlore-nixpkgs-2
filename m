From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/buildbot: pin sqlalchemy at 1.4.47
Date: Thu, 06 Apr 2023 21:47:14 +0000
Message-ID: <225056.patch.41bf34d127cb@nixpkgs.nixlore.dev>
In-Reply-To: <225056@nixpkgs.nixlore.dev>
References: <225056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225056/commits/41bf34d127cb7840d60a70bf1ecb9c5e33bd6db7
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/buildbot/default.nix       | 55 ++++++++-----------
 1 file changed, 22 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/buildbot/default.nix b/pkgs/development/python-modules/buildbot/default.nix
index c1a0de718200..6accc257af64 100644
--- a/pkgs/development/python-modules/buildbot/default.nix
+++ b/pkgs/development/python-modules/buildbot/default.nix
@@ -1,33 +1,9 @@
 { lib
 , stdenv
-, buildPythonPackage
-, fetchPypi
 , makeWrapper
 , pythonOlder
-, python
-, twisted
-, jinja2
-, msgpack
-, zope_interface
-, sqlalchemy
-, alembic
-, python-dateutil
-, txaio
-, autobahn
-, pyjwt
-, pyyaml
-, treq
-, txrequests
-, pypugjs
-, boto3
-, moto
-, mock
-, lz4
-, setuptoolsTrial
-, buildbot-worker
+, python3
 , buildbot-pkg
-, buildbot-plugins
-, parameterized
 , git
 , openssh
 , glibcLocales
@@ -35,7 +11,19 @@
 }:
 
 let
-  withPlugins = plugins: buildPythonPackage {
+  python = python3.override {
+    packageOverrides = (self: super: {
+      sqlalchemy = super.sqlalchemy.overridePythonAttrs (old: rec {
+        version = "1.4.47";
+        src = self.fetchPypi {
+          pname = "SQLAlchemy";
+          inherit version;
+          hash = "sha256-lfwC9/wfMZmqpHqKdXQ3E0z2GOnZlMhO/9U/Uww4WG8=";
+        };
+      });
+    });
+  };
+  withPlugins = plugins: python.pkgs.buildPythonPackage {
     pname = "${package.pname}-with-plugins";
     inherit (package) version;
     format = "other";
@@ -61,19 +49,19 @@ let
     };
   };
 
-  package = buildPythonPackage rec {
+  package = python.pkgs.buildPythonPackage rec {
     pname = "buildbot";
     version = "3.7.0";
     format = "setuptools";
 
     disabled = pythonOlder "3.7";
 
-    src = fetchPypi {
+    src = python.pkgs.fetchPypi {
       inherit pname version;
       hash = "sha256-YMLT1SP6NenJIUVTvr58GVrtNXHw+bhfgMpZu3revG4=";
     };
 
-    propagatedBuildInputs = [
+    propagatedBuildInputs = with python.pkgs; [
       # core
       twisted
       jinja2
@@ -87,10 +75,10 @@ let
       pyjwt
       pyyaml
     ]
-      # tls
-      ++ twisted.optional-dependencies.tls;
+    # tls
+    ++ twisted.optional-dependencies.tls;
 
-    nativeCheckInputs = [
+    nativeCheckInputs = with python.pkgs; [
       treq
       txrequests
       pypugjs
@@ -149,4 +137,5 @@ let
       broken = stdenv.isDarwin;
     };
   };
-in package
+in
+package
