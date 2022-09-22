From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.elasticsearch: 7.16.3 -> 8.4.2
Date: Thu, 22 Sep 2022 00:19:24 +0000
Message-ID: <192340.patch.3d646b10c42e@nixpkgs.nixlore.dev>
In-Reply-To: <192340@nixpkgs.nixlore.dev>
References: <192340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192340/commits/3d646b10c42e26fc7085ef3b728e1b19c11617e5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the documentation, enable the tests, prune dependencies, expose
optional-dependencies.

Drop inactive maintainer.
---
 .../python-modules/elasticsearch/default.nix  | 79 +++++++++++++++----
 1 file changed, 64 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/elasticsearch/default.nix b/pkgs/development/python-modules/elasticsearch/default.nix
index 33e91ebc22c1..3f08efb797f9 100644
--- a/pkgs/development/python-modules/elasticsearch/default.nix
+++ b/pkgs/development/python-modules/elasticsearch/default.nix
@@ -1,29 +1,78 @@
-{ buildPythonPackage
-, fetchPypi
-, urllib3, requests
-, nosexcover, mock
-, lib
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# docs
+, sphinx-rtd-theme
+, sphinxHook
+
+# propagates
+, elastic-transport
+
+# extras
+, aiohttp
+, requests
+
+# tests
+, numpy
+, pandas
+, pytest-asyncio
+, pytestCheckHook
+, python-dateutil
+, pyyaml
 }:
 
 buildPythonPackage (rec {
   pname = "elasticsearch";
-  version = "7.16.3";
+  version = "8.4.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "elastic";
+    repo = "elasticsearch-py";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OjgfqEcKQH8ESvkcr2Ue2Q7KW2ykfrZccxm8kxzOClU=";
+  };
+
+  postPatch = ''
+    sed -i '/addopts/d' setup.cfg
+  '';
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs = [
+    sphinx-rtd-theme
+    sphinxHook
+  ];
+
+  sphinxRoot = "docs/sphinx";
+
+  propagatedBuildInputs = [
+    elastic-transport
+  ];
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "8adf8bc351ed55df7296be1009d38a1c999c0abc7d8700fa88533f1ad6087c5e";
+  passthru.optional-dependencies = {
+    async = [ aiohttp ];
+    requests = [ requests ];
   };
 
-  # Check is disabled because running them destroy the content of the local cluster!
-  # https://github.com/elasticsearch/elasticsearch-py/tree/master/test_elasticsearch
-  doCheck = false;
-  propagatedBuildInputs = [ urllib3 requests ];
-  buildInputs = [ nosexcover mock ];
+  checkInputs = [
+    numpy
+    pandas
+    pytest-asyncio
+    pytestCheckHook
+    python-dateutil
+    pyyaml
+  ] ++ lib.flatten (lib.attrValues passthru.optional-dependencies);
 
   meta = with lib; {
+    changelog = "https://github.com/elastic/elasticsearch-py/releases/tag/v${version}";
     description = "Official low-level client for Elasticsearch";
     homepage = "https://github.com/elasticsearch/elasticsearch-py";
     license = licenses.asl20;
-    maintainers = with maintainers; [ desiderius ];
+    maintainers = with maintainers; [ ];
   };
 })
