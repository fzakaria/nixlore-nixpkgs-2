From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] tornado: fix failglob
Date: Mon, 25 Oct 2021 13:45:17 +0000
Message-ID: <142860.patch.86eadd842ac6@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/86eadd842ac6d369df2581c819088f96f148bdf8
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tornado/5.nix       | 4 +++-
 pkgs/development/python-modules/tornado/default.nix | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tornado/5.nix b/pkgs/development/python-modules/tornado/5.nix
index 87b4ce86a1c3..5ad67c40d81c 100644
--- a/pkgs/development/python-modules/tornado/5.nix
+++ b/pkgs/development/python-modules/tornado/5.nix
@@ -19,7 +19,9 @@ buildPythonPackage rec {
   # We specify the name of the test files to prevent
   # https://github.com/NixOS/nixpkgs/issues/14634
   checkPhase = ''
-    ${python.interpreter} -m unittest discover '*_test.py'
+    # FIXME the glob pattern fails. It should work removing the shopt line
+    shopt -u failglob
+    ${python.interpreter} -m unittest discover *_test.py
   '';
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index 8cb1a7446869..fb5d7297371d 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   checkPhase = ''
     # FIXME the glob pattern fails. It should work removing the shopt line
     shopt -u failglob
-    ${python.interpreter} -m unittest discover '*_test.py'
+    ${python.interpreter} -m unittest discover *_test.py
   '';
 
   src = fetchPypi {
