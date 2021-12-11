From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3.pkgs.cgen: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:33 +0000
Message-ID: <150251.patch.44e10a197b01@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/44e10a197b01418b62b71bd1d3837fe169e4b67d
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/cgen/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cgen/default.nix b/pkgs/development/python-modules/cgen/default.nix
index 06beebc2f326..0b599be59a60 100644
--- a/pkgs/development/python-modules/cgen/default.nix
+++ b/pkgs/development/python-modules/cgen/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pytools
 , numpy
 , pytest
@@ -10,9 +10,11 @@ buildPythonPackage rec {
   pname = "cgen";
   version = "2020.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "4ec99d0c832d9f95f5e51dd18a629ad50df0b5464ce557ef42c6e0cd9478bfcf";
+  src = fetchFromGitHub {
+     owner = "inducer";
+     repo = "cgen";
+     rev = "v2020.1";
+     sha256 = "0hpm5j7kh5xqcn5x2p1ykyhd6aa3cysj4y0qg6hb6gg00gjrwzpd";
   };
 
   checkInputs = [ pytest ];
