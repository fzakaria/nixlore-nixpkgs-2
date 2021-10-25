From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/35] tornado: add fixme for failglob
Date: Mon, 25 Oct 2021 13:45:14 +0000
Message-ID: <142860.patch.c49ebcdc3a44@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/c49ebcdc3a4443170773c11a1eabc14310641d85
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tornado/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index 1f07c9e5ac5d..8cb1a7446869 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -11,6 +11,9 @@ buildPythonPackage rec {
   # We specify the name of the test files to prevent
   # https://github.com/NixOS/nixpkgs/issues/14634
   checkPhase = ''
+    # FIXME the glob pattern fails. It should work removing the shopt line
+    shopt -u failglob
+    ${python.interpreter} -m unittest discover '*_test.py'
   '';
 
   src = fetchPypi {
