From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3.pkgs.aws-xray-sdk: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:04:54 +0000
Message-ID: <150251.patch.e004f181bb6e@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/e004f181bb6eb35588fb6f53db881db1ec8b8692
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/aws-xray-sdk/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aws-xray-sdk/default.nix b/pkgs/development/python-modules/aws-xray-sdk/default.nix
index a304fae19df1..88fe08e3ebb5 100644
--- a/pkgs/development/python-modules/aws-xray-sdk/default.nix
+++ b/pkgs/development/python-modules/aws-xray-sdk/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pythonOlder
 , importlib-metadata
 , jsonpickle
@@ -14,9 +14,11 @@ buildPythonPackage rec {
   pname = "aws-xray-sdk";
   version = "2.8.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "90c2fcc982a770e86d009a4c3d2b5c3e372da91cb8284d982bae458e2c0bb268";
+  src = fetchFromGitHub {
+     owner = "aws";
+     repo = "aws-xray-sdk-python";
+     rev = "2.8.0";
+     sha256 = "1kxhplfhb1asnqk0vr0r3adq0ainwhy5fn0x7xjvihslrj6f77xl";
   };
 
   propagatedBuildInputs = [
