From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.html-sanitizer: 1.9.3 -> 2.1
Date: Fri, 30 Jun 2023 07:37:19 +0000
Message-ID: <240675.patch.ea30de5da887@nixpkgs.nixlore.dev>
In-Reply-To: <240675@nixpkgs.nixlore.dev>
References: <240675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240675/commits/ea30de5da887784a5f60c86683d2120e261c4b34
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matthiask/html-sanitizer/compare/refs/tags/1.9.3...2.1

Changelog: https://github.com/matthiask/html-sanitizer/blob/2.1/CHANGELOG.rst
---
 .../python-modules/html-sanitizer/default.nix         | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/html-sanitizer/default.nix b/pkgs/development/python-modules/html-sanitizer/default.nix
index 8c747d8a7588..e5446d31a6a9 100644
--- a/pkgs/development/python-modules/html-sanitizer/default.nix
+++ b/pkgs/development/python-modules/html-sanitizer/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, hatchling
 , lxml
 , beautifulsoup4
 , pytestCheckHook
@@ -9,8 +10,8 @@
 
 buildPythonPackage rec {
   pname = "html-sanitizer";
-  version = "1.9.3";
-  format = "setuptools";
+  version = "2.1";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -18,9 +19,13 @@ buildPythonPackage rec {
     owner = "matthiask";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-1JSdi1PFM+N+UuEPfgWkOZw8S2PZ4ntadU0wnVJNnjw=";
+    hash = "sha256-t9mwsieFwdRPkOcnOc66lau+S9naK6Ys79zgIv3+3qw=";
   };
 
+  nativeBuildInputs = [
+    hatchling
+  ];
+
   propagatedBuildInputs = [
     lxml
     beautifulsoup4
