From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] WIP: Run tests by fetching from GitHub rather than PyPI
Date: Wed, 20 Jan 2021 11:12:46 +0000
Message-ID: <110141.patch.7800cf7d9550@nixpkgs.nixlore.dev>
In-Reply-To: <110141@nixpkgs.nixlore.dev>
References: <110141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110141/commits/7800cf7d9550a5aa84a8546e9b790dc2f4b929d3
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two tests failing, struggling to understand why.
---
 .../python-modules/pytest-order/default.nix   | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-order/default.nix b/pkgs/development/python-modules/pytest-order/default.nix
index a72afb13eec6..8ce365f4660b 100644
--- a/pkgs/development/python-modules/pytest-order/default.nix
+++ b/pkgs/development/python-modules/pytest-order/default.nix
@@ -1,19 +1,32 @@
 { buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , lib
 , pytest
+, pytest-xdist
+, pytest-dependency
+, pytest-mock
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "pytest-order";
   version = "0.9.3";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1qd9zfpcbzm43knkg3ap22wssqabc2wn5ynlgg661xg6r6g6iy4k";
+  src = fetchFromGitHub {
+    owner = "mrbean-bremen";
+    repo = "pytest-order";
+    rev = "486e0966c651f3c57bbc2172e9914e478de55b6b";
+    sha256 = "1mfw2x8r5hn4g5cd6jca92lvqrd9297gsc5bvz18dzjlrm8zlycc";
   };
 
-  propagatedBuildInputs = [ pytest ];
+  propagatedBuildInputs = [
+    pytest
+    pytest-xdist
+    pytest-dependency
+    pytest-mock
+  ];
+
+  checkInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Pytest plugin that allows you to customize the order in which your tests are run";
