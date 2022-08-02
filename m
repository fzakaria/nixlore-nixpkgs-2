From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipx: fix build
Date: Tue, 02 Aug 2022 11:29:29 +0000
Message-ID: <184799.patch.d93dd1cb253a@nixpkgs.nixlore.dev>
In-Reply-To: <184799@nixpkgs.nixlore.dev>
References: <184799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184799/commits/d93dd1cb253aa7545c26a90a7077726da4584d33
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pipx/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index fb0cef01705c..9f74a714c94c 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -7,6 +7,7 @@
 , packaging
 , importlib-metadata
 , pytestCheckHook
+, python
 }:
 
 buildPythonPackage rec {
@@ -14,6 +15,7 @@ buildPythonPackage rec {
   version = "1.1.0";
 
   disabled = pythonOlder "3.6";
+  format = "pyproject";
 
   # no tests in the pypi tarball, so we directly fetch from github
   src = fetchFromGitHub {
@@ -27,6 +29,7 @@ buildPythonPackage rec {
     userpath
     argcomplete
     packaging
+    python.pkgs.hatchling
   ] ++ lib.optionals (pythonOlder "3.8") [
     importlib-metadata
   ];
@@ -61,6 +64,7 @@ buildPythonPackage rec {
     "legacy_venv"
     "determination"
     "json"
+    "test_list_short"
   ];
 
   meta = with lib; {
