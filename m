From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3.pkgs.databricks-cli: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:14 +0000
Message-ID: <150251.patch.11059db083cd@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/11059db083cd4e229deec61d2469d222e640bc15
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/databricks-cli/default.nix          | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/databricks-cli/default.nix b/pkgs/development/python-modules/databricks-cli/default.nix
index bb8bda922872..a9ffa155be99 100644
--- a/pkgs/development/python-modules/databricks-cli/default.nix
+++ b/pkgs/development/python-modules/databricks-cli/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi
+{ lib, buildPythonPackage, fetchFromGitHub
 , click
 , requests
 , tabulate
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   pname = "databricks-cli";
   version = "0.16.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "3e9a65a19a589b795ebbd9b3b16a8e470d612d57d6216ae44a9c7a735e4080e6";
+  src = fetchFromGitHub {
+     owner = "databricks";
+     repo = "databricks-cli";
+     rev = "0.16.2";
+     sha256 = "0immd6csbdfkbls237lk9ajhr6s7m878n5jkw5m4gsd7049ns1f4";
   };
 
   checkInputs = [
