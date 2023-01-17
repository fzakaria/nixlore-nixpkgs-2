From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.txaio: add changelog to meta
Date: Tue, 17 Jan 2023 08:16:21 +0000
Message-ID: <211198.patch.cfe940406eed@nixpkgs.nixlore.dev>
In-Reply-To: <211198@nixpkgs.nixlore.dev>
References: <211198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211198/commits/cfe940406eedcb9827a461f94083688dfacb2978
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txaio/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
index 02cf7c0fda6a..ef1f286c0014 100644
--- a/pkgs/development/python-modules/txaio/default.nix
+++ b/pkgs/development/python-modules/txaio/default.nix
@@ -12,11 +12,13 @@
 buildPythonPackage rec {
   pname = "txaio";
   version = "22.2.1";
+  format = "setuptools";
+
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-LkWCtw8EsjRZCCVGhKmEIGwNm1DjB0okpMVauiHSTQE=";
+    hash = "sha256-LkWCtw8EsjRZCCVGhKmEIGwNm1DjB0okpMVauiHSTQE=";
   };
 
   propagatedBuildInputs = [
@@ -42,11 +44,14 @@ buildPythonPackage rec {
     "test_cancel"
   ];
 
-  pythonImportsCheck = [ "txaio" ];
+  pythonImportsCheck = [
+    "txaio"
+  ];
 
   meta = with lib; {
     description = "Utilities to support code that runs unmodified on Twisted and asyncio";
     homepage = "https://github.com/crossbario/txaio";
+    changelog = "https://github.com/crossbario/txaio/blob/v${version}/docs/releases.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
