From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] 0.9.3 -> 0.9.4 after tests included in new release
Date: Wed, 20 Jan 2021 11:12:48 +0000
Message-ID: <110141.patch.bd9a373bfd8c@nixpkgs.nixlore.dev>
In-Reply-To: <110141@nixpkgs.nixlore.dev>
References: <110141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110141/commits/bd9a373bfd8c72219625a69c587cf2c158fb7e02
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussion with the repo owner, the tests were included in the PyPI
release. This seems to have fixed all problems with execution of the tests in
the fetch-from-github approach.
---
 .../python-modules/pytest-order/default.nix        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-order/default.nix b/pkgs/development/python-modules/pytest-order/default.nix
index bb3af6696a52..e85c91bc0e00 100644
--- a/pkgs/development/python-modules/pytest-order/default.nix
+++ b/pkgs/development/python-modules/pytest-order/default.nix
@@ -1,5 +1,5 @@
 { buildPythonPackage
-, fetchFromGitHub
+, fetchPypi
 , lib
 , pytest
 , pytest-xdist
@@ -10,15 +10,15 @@
 
 buildPythonPackage rec {
   pname = "pytest-order";
-  version = "0.9.3";
+  version = "0.9.4";
 
-  src = fetchFromGitHub {
-    owner = "mrbean-bremen";
-    repo = "pytest-order";
-    rev = "486e0966c651f3c57bbc2172e9914e478de55b6b";
-    sha256 = "1mfw2x8r5hn4g5cd6jca92lvqrd9297gsc5bvz18dzjlrm8zlycc";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0b7i8z6rywnkb3skyg8bnfqgkjrwvkn64b4q07wfl1q7x65ksd26";
   };
 
+  checkPhase = false;
+
   propagatedBuildInputs = [ pytest ];
 
   checkInputs = [
