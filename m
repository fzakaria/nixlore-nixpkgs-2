From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/35] tornado: quote glob to prevent expansion
Date: Mon, 25 Oct 2021 13:45:09 +0000
Message-ID: <142860.patch.debf515ffaf6@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/debf515ffaf6e2a323c2ab5a4322f15f0babe3dd
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tornado/5.nix       | 2 +-
 pkgs/development/python-modules/tornado/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tornado/5.nix b/pkgs/development/python-modules/tornado/5.nix
index 2905f89dc0cc..87b4ce86a1c3 100644
--- a/pkgs/development/python-modules/tornado/5.nix
+++ b/pkgs/development/python-modules/tornado/5.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   # We specify the name of the test files to prevent
   # https://github.com/NixOS/nixpkgs/issues/14634
   checkPhase = ''
-    ${python.interpreter} -m unittest discover *_test.py
+    ${python.interpreter} -m unittest discover '*_test.py'
   '';
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index 6f6af1383369..3682ee3a9da5 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   # We specify the name of the test files to prevent
   # https://github.com/NixOS/nixpkgs/issues/14634
   checkPhase = ''
-    ${python.interpreter} -m unittest discover tornado/test/*_test.py
+    ${python.interpreter} -m unittest discover '*_test.py'
   '';
 
   src = fetchPypi {
