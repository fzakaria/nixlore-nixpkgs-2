From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.ufoLib2: 0.13.1 -> 0.14.0
Date: Thu, 29 Dec 2022 13:35:46 +0000
Message-ID: <208232.patch.d27ea37e462a@nixpkgs.nixlore.dev>
In-Reply-To: <208232@nixpkgs.nixlore.dev>
References: <208232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208232/commits/d27ea37e462ad10a996d74b40eba7cc8d5854e21
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ufoLib2/default.nix        | 31 +++++++++++++------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ufoLib2/default.nix b/pkgs/development/python-modules/ufoLib2/default.nix
index fab42e5169b8..e42b6766f439 100644
--- a/pkgs/development/python-modules/ufoLib2/default.nix
+++ b/pkgs/development/python-modules/ufoLib2/default.nix
@@ -4,35 +4,46 @@
 , attrs
 , fonttools
 , pytestCheckHook
-, fs
 , setuptools-scm
+
+# optionals
+, cattrs
+, lxml
+, orjson
+, msgpack
 }:
 
 buildPythonPackage rec {
   pname = "ufoLib2";
-  version = "0.13.1";
-
+  version = "0.14.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-MnWi2mI+bUt+4pyYTNs6W4a7wj8KHOlEhti7XDCKpHs=";
+    hash = "sha256-OdUJfNe3nOQyCf3nT9/5y/C8vZXnSAWiLHvZ8GXMViw=";
   };
 
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     attrs
     fonttools
-    # required by fonttools[ufo]
-    fs
-  ];
+  ] ++ fonttools.optional-dependencies.ufo;
 
-  nativeBuildInputs = [ setuptools-scm ];
+  passthru.optional-dependencies = {
+    lxml = [ lxml ];
+    converters = [ cattrs ];
+    json = [ cattrs orjson ];
+    msgpack = [ cattrs msgpack ];
+  };
 
   checkInputs = [
     pytestCheckHook
-  ];
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
-pythonImportsCheck = [ "ufoLib2" ];
+  pythonImportsCheck = [ "ufoLib2" ];
 
   meta = with lib; {
     description = "Library to deal with UFO font sources";
