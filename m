From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3.pkgs.blessed: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:15 +0000
Message-ID: <150251.patch.0c23d6963253@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/0c23d696325350a6dea1e168a17e479d346355bd
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/blessed/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/blessed/default.nix b/pkgs/development/python-modules/blessed/default.nix
index c2b03d35a21c..84d29b5b4840 100644
--- a/pkgs/development/python-modules/blessed/default.nix
+++ b/pkgs/development/python-modules/blessed/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, six
+{ lib, buildPythonPackage, fetchFromGitHub, six
 , wcwidth, pytest, mock, glibcLocales
 }:
 
@@ -6,9 +6,11 @@ buildPythonPackage rec {
   pname = "blessed";
   version = "1.19.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "4db0f94e5761aea330b528e84a250027ffe996b5a94bf03e502600c9a5ad7a61";
+  src = fetchFromGitHub {
+     owner = "jquast";
+     repo = "blessed";
+     rev = "1.19.0";
+     sha256 = "15yg7qjg83xdfdh62zplsi0spnniqpxs6h5p2k5v35w3h43sh50r";
   };
 
   checkInputs = [ pytest mock glibcLocales ];
