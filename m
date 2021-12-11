From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3.pkgs.bkcharts: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:12 +0000
Message-ID: <150251.patch.634555f8fc99@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/634555f8fc992b7b33e0bb016736634f0f58cb78
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bkcharts/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bkcharts/default.nix b/pkgs/development/python-modules/bkcharts/default.nix
index 9e105c09d57b..0083733b9128 100644
--- a/pkgs/development/python-modules/bkcharts/default.nix
+++ b/pkgs/development/python-modules/bkcharts/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , numpy
 , pandas
 }:
@@ -10,9 +10,11 @@ buildPythonPackage rec {
   pname = "bkcharts";
   version = "0.2";
 
-  src = fetchPypi {
-    inherit version pname;
-    sha256 = "a5eaa8e78853dcecaa46345812e4fabe9cd3b96330ebf0809f640a4a0556d72e";
+  src = fetchFromGitHub {
+     owner = "bokeh";
+     repo = "bkcharts";
+     rev = "0.2";
+     sha256 = "0yzdsaackpnfhiy0jhkhhmysiaj695140dl6pz99c6vcpwd89q5v";
   };
 
   propagatedBuildInputs = [ numpy pandas ];
