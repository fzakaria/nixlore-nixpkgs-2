From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python310Packages.flask-caching: add async support
Date: Fri, 24 Feb 2023 13:08:22 +0000
Message-ID: <218018.patch.e39f74aeb954@nixpkgs.nixlore.dev>
In-Reply-To: <218018@nixpkgs.nixlore.dev>
References: <218018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218018/commits/e39f74aeb954181db545e3c437c93fb6b9ad5983
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-caching/default.nix          | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flask-caching/default.nix b/pkgs/development/python-modules/flask-caching/default.nix
index 0f4b8a1433c4..e64460096778 100644
--- a/pkgs/development/python-modules/flask-caching/default.nix
+++ b/pkgs/development/python-modules/flask-caching/default.nix
@@ -1,30 +1,31 @@
 { lib
 , stdenv
 , buildPythonPackage
-, pythonOlder
-, fetchPypi
 , cachelib
+, fetchPypi
 , flask
 , pytest-asyncio
 , pytest-xprocess
 , pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "Flask-Caching";
   version = "2.0.2";
   format = "setuptools";
+
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-JLYMVS1ZqWBcwbakLFbNs5qCoo2rRTK77bkiKuVOy04=";
+    hash = "sha256-JLYMVS1ZqWBcwbakLFbNs5qCoo2rRTK77bkiKuVOy04=";
   };
 
   propagatedBuildInputs = [
     cachelib
     flask
-  ];
+  ] ++ flask.optional-dependencies.async;
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -47,7 +48,7 @@ buildPythonPackage rec {
     description = "A caching extension for Flask";
     homepage = "https://github.com/pallets-eco/flask-caching";
     changelog = "https://github.com/pallets-eco/flask-caching/blob/v${version}/CHANGES.rst";
-    maintainers = with maintainers; [ ];
     license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
   };
 }
