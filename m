From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python310Packages.plotnine: 0.9.0 -> 0.10.1
Date: Wed, 28 Dec 2022 19:32:56 +0000
Message-ID: <208143.patch.0207af197f27@nixpkgs.nixlore.dev>
In-Reply-To: <208143@nixpkgs.nixlore.dev>
References: <208143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208143/commits/0207af197f27734f57e1a3c7f75e4023683398b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/has2k1/plotnine/releases/tag/v0.10.1
---
 .../python-modules/plotnine/default.nix       | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
index 9c71ac58f555..e6cb98a30542 100644
--- a/pkgs/development/python-modules/plotnine/default.nix
+++ b/pkgs/development/python-modules/plotnine/default.nix
@@ -1,26 +1,36 @@
 { lib
-, fetchPypi
+, adjusttext
 , buildPythonPackage
+, fetchPypi
+, geopandas
 , matplotlib
-, scipy
-, patsy
+, mizani
 , pandas
-, statsmodels
+, patsy
 , pytestCheckHook
-, geopandas
+, pythonOlder
 , scikit-misc
-, adjusttext
-, mizani }:
+, scipy
+, setuptools-scm
+, statsmodels
+}:
 
 buildPythonPackage rec {
   pname = "plotnine";
-  version = "0.9.0";
+  version = "0.10.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-DompMBXzxx1oRKx6qfsNoJuQj199+n3V1opcoysuvOo=";
+    hash = "sha256-2RKgS2ONz4IsUaZ4i4VmQjI0jVFfFR2zpkwAAZZvaEE=";
   };
 
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace " --cov=plotnine --cov-report=xml" ""
