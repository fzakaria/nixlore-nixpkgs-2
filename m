From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3.pkgs.crayons: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:02 +0000
Message-ID: <150251.patch.f59f4034ac94@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/f59f4034ac946af6bab1788262751babf31e9502
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/crayons/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/crayons/default.nix b/pkgs/development/python-modules/crayons/default.nix
index 53caec665964..619bf8bfc497 100644
--- a/pkgs/development/python-modules/crayons/default.nix
+++ b/pkgs/development/python-modules/crayons/default.nix
@@ -1,12 +1,14 @@
-{ lib, fetchPypi, buildPythonPackage, colorama }:
+{ lib, fetchFromGitHub, buildPythonPackage, colorama }:
 
 buildPythonPackage rec {
   pname = "crayons";
   version = "0.4.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "bd33b7547800f2cfbd26b38431f9e64b487a7de74a947b0fafc89b45a601813f";
+  src = fetchFromGitHub {
+     owner = "kennethreitz";
+     repo = "crayons";
+     rev = "v0.4.0";
+     sha256 = "0zmls5c67mxyxzlwvagiidlrxy1f6f8kwm5afjsydhn19h4rd7za";
   };
 
   propagatedBuildInputs = [ colorama ];
