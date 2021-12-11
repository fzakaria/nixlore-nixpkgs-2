From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3.pkgs.cwcwidth: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:10 +0000
Message-ID: <150251.patch.785df992c0d5@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/785df992c0d512bd25e395411bd9ade33a05b913
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/cwcwidth/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cwcwidth/default.nix b/pkgs/development/python-modules/cwcwidth/default.nix
index ede96fc3b41d..ecef41342d1c 100644
--- a/pkgs/development/python-modules/cwcwidth/default.nix
+++ b/pkgs/development/python-modules/cwcwidth/default.nix
@@ -1,13 +1,15 @@
-{ lib, buildPythonPackage, fetchPypi, cython, pytestCheckHook }:
+{ lib, buildPythonPackage, fetchFromGitHub, cython, pytestCheckHook }:
 
 buildPythonPackage rec {
   pname = "cwcwidth";
   version = "0.1.4";
   format = "pyproject";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1azrphpkcyggg38xvkfb9dpc4xmmm90p02kf8dkqd4d6j5w96aj8";
+  src = fetchFromGitHub {
+     owner = "sebastinas";
+     repo = "cwcwidth";
+     rev = "v0.1.4";
+     sha256 = "1w6sfkim23l6mcyj303iwisfv77c338rlxf5zpcxsrs6b9r3s2lx";
   };
 
   nativeBuildInputs = [ cython ];
