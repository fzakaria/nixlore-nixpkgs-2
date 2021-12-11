From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3.pkgs.bluepy: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:19 +0000
Message-ID: <150251.patch.133080ddd135@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/133080ddd1352a221eb82c55d83e540100353ea5
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bluepy/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bluepy/default.nix b/pkgs/development/python-modules/bluepy/default.nix
index 11930050ba34..20c67409f94c 100644
--- a/pkgs/development/python-modules/bluepy/default.nix
+++ b/pkgs/development/python-modules/bluepy/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pkg-config
 , glib
 }:
@@ -9,9 +9,11 @@ buildPythonPackage rec {
   pname = "bluepy";
   version = "1.3.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1v0wjy1rz0rbwghr1z3xhdm06lqn9iig6vr5j2wmymh3w6pysw9a";
+  src = fetchFromGitHub {
+     owner = "IanHarvey";
+     repo = "bluepy";
+     rev = "v/1.3.0";
+     sha256 = "0rlzq4rj929m8rn0391fpc4awpr2z1l4hv5wmba3vg610wzi8ak4";
   };
 
   buildInputs = [ glib ];
