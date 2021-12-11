From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3.pkgs.bcdoc: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:00 +0000
Message-ID: <150251.patch.e5b4a04e9beb@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/e5b4a04e9beb049e2939e5bc5380986f41b95273
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bcdoc/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bcdoc/default.nix b/pkgs/development/python-modules/bcdoc/default.nix
index 29c267aa45fb..aa2c08a53b51 100644
--- a/pkgs/development/python-modules/bcdoc/default.nix
+++ b/pkgs/development/python-modules/bcdoc/default.nix
@@ -1,12 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi, docutils, six }:
+{ lib, buildPythonPackage, fetchFromGitHub, docutils, six }:
 
 buildPythonPackage rec {
   pname = "bcdoc";
   version = "0.16.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f568c182e06883becf7196f227052435cffd45604700c82362ca77d3427b6202";
+  src = fetchFromGitHub {
+     owner = "boto";
+     repo = "bcdoc";
+     rev = "0.16.0";
+     sha256 = "0m6w5rrfwmhdh8g90rapbc8v2d4ynwhqlpys7zwc0920yyjmgvfw";
   };
 
   buildInputs = [ docutils six ];
