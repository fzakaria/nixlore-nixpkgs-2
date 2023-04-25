From: "Eryg Kai" <dev@eryg.komyu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searx: pin flask-babel to 2.0.0
Date: Tue, 25 Apr 2023 04:46:59 +0000
Message-ID: <228078.patch.80d68ba63c8a@nixpkgs.nixlore.dev>
In-Reply-To: <228078@nixpkgs.nixlore.dev>
References: <228078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228078/commits/80d68ba63c8a85bb19ede6b115058145e1dff557
X-GitHub-Login: eryg-kai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

searx depends on flask-babel@2.0.0; when ran with 3.x it fails with
"'Babel' object has no attribute 'localeselector'".
---
 pkgs/servers/web-apps/searx/default.nix | 35 ++++++++++++++++++++++---
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
index 60a8e22a4845..ba2fed5e1dfd 100644
--- a/pkgs/servers/web-apps/searx/default.nix
+++ b/pkgs/servers/web-apps/searx/default.nix
@@ -1,8 +1,35 @@
-{ lib, nixosTests, python3, python3Packages, fetchFromGitHub, fetchpatch }:
+{ lib, nixosTests, python3, fetchFromGitHub, fetchpatch }:
 
-with python3Packages;
-
-toPythonModule (buildPythonApplication rec {
+let
+  py = python3.override {
+    packageOverrides = self: super: {
+      # searx depends on flask-babel@2.0.0; when ran with 3.x it fails with
+      # "'Babel' object has no attribute 'localeselector'".
+      flask-babel = super.flask-babel.overridePythonAttrs (oldAttrs: rec {
+        version = "2.0.0";
+        src = super.fetchPypi {
+          pname = "Flask-Babel";
+          inherit version;
+          sha256 = "sha256-+fr0XNsuGjLqLsFEA1h9QpUQjzUBenghorGsuM/ZJX0=";
+        };
+        nativeBuildInputs = [ ];
+        format = "setuptools";
+        outputs = [ "out" ];
+      });
+      # Must downgrade babel as well for flask-babel@2.0.0.
+      babel = super.babel.overridePythonAttrs (oldAttrs: rec {
+        version = "2.11.0";
+        src = super.fetchPypi {
+          pname = "Babel";
+          inherit version;
+          hash = "sha256-XvSzImsBgN7d7UIpZRyLDho6aig31FoHMnLzE+TPl/Y=";
+        };
+        propagatedBuildInputs = [ self.pytz ];
+      });
+    };
+  };
+in
+with py.pkgs; toPythonModule (buildPythonApplication rec {
   pname = "searx";
   version = "1.1.0";
 
