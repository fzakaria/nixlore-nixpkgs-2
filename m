From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.universal-pathlib: disable on unsupported Python releases
Date: Mon, 28 Aug 2023 21:45:19 +0000
Message-ID: <252043.patch.e6699a5d4853@nixpkgs.nixlore.dev>
In-Reply-To: <252043@nixpkgs.nixlore.dev>
References: <252043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252043/commits/e6699a5d48535deaeb04811cdb654b1d2d12968d
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/universal-pathlib/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/universal-pathlib/default.nix b/pkgs/development/python-modules/universal-pathlib/default.nix
index 20b3568edcb9f..a12bb7dfac202 100644
--- a/pkgs/development/python-modules/universal-pathlib/default.nix
+++ b/pkgs/development/python-modules/universal-pathlib/default.nix
@@ -4,6 +4,7 @@
 , setuptools
 , setuptools-scm
 , fsspec
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -11,6 +12,8 @@ buildPythonPackage rec {
   version = "0.1.2";
   format = "pyproject";
 
+  disabled = pythonOlder "3.8";
+
   src = fetchPypi {
     pname = "universal_pathlib";
     inherit version;
