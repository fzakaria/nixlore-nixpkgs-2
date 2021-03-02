From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.virtualenv: don't add fish as a checkInput
Date: Tue, 02 Mar 2021 06:35:42 +0000
Message-ID: <114809.patch.5e15f5a1cd92@nixpkgs.nixlore.dev>
In-Reply-To: <114809@nixpkgs.nixlore.dev>
References: <114809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114809/commits/5e15f5a1cd92b1f9eecefc4a995099bfa1aafe03
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, everything that touches fish is a mass-rebuild. Not ideal.
---
 pkgs/development/python-modules/virtualenv/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 6d2c19d36750..538ff18c2f43 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -5,7 +5,6 @@
 , distlib
 , fetchPypi
 , filelock
-, fish
 , flaky
 , importlib-metadata
 , importlib-resources
@@ -56,7 +55,6 @@ buildPythonPackage rec {
 
   checkInputs = [
     cython
-    fish
     flaky
     pytest-freezegun
     pytest-mock
