From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3.pkgs.click-repl: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:41 +0000
Message-ID: <150251.patch.2eb287c7bcd2@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/2eb287c7bcd20559a3cd1a88257ac919e24b2050
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/click-repl/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/click-repl/default.nix b/pkgs/development/python-modules/click-repl/default.nix
index 84665ecb0950..fb16cb7ccb1c 100644
--- a/pkgs/development/python-modules/click-repl/default.nix
+++ b/pkgs/development/python-modules/click-repl/default.nix
@@ -1,12 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi, click, prompt-toolkit }:
+{ lib, buildPythonPackage, fetchFromGitHub, click, prompt-toolkit }:
 
 buildPythonPackage rec {
   pname = "click-repl";
   version = "0.2.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "cd12f68d745bf6151210790540b4cb064c7b13e571bc64b6957d98d120dacfd8";
+  src = fetchFromGitHub {
+     owner = "click-contrib";
+     repo = "click-repl";
+     rev = "0.2.0";
+     sha256 = "16ybsnwlj2jlqcfxflky8jz7i3nhrd3f6mvkpgs95618l8lx994i";
   };
 
   propagatedBuildInputs = [ click prompt-toolkit ];
