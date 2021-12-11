From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3.pkgs.css-parser: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:06 +0000
Message-ID: <150251.patch.b3cfdb512e43@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/b3cfdb512e4339af41f53f1b14a68db7fd9ddb51
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/css-parser/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/css-parser/default.nix b/pkgs/development/python-modules/css-parser/default.nix
index 7791c2b9a237..d137888be8a3 100644
--- a/pkgs/development/python-modules/css-parser/default.nix
+++ b/pkgs/development/python-modules/css-parser/default.nix
@@ -1,12 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchFromGitHub }:
 
 buildPythonPackage rec {
   pname = "css-parser";
   version = "1.0.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "4ed448a8a5622edb1d30d616bbc4bd3d30f11be922343d7a92d7e418e324af2e";
+  src = fetchFromGitHub {
+     owner = "ebook-utils";
+     repo = "css-parser";
+     rev = "v1.0.6";
+     sha256 = "0nk444f01c7c7cqc3v51698kqgijyg65mg0a882bngydzixf1qwn";
   };
 
   # Test suite not included in tarball yet
