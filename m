From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pykakasi: add pkg_resources requirement
Date: Wed, 05 Apr 2023 13:38:39 +0000
Message-ID: <224821.patch.8a2a094c4e90@nixpkgs.nixlore.dev>
In-Reply-To: <224821@nixpkgs.nixlore.dev>
References: <224821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224821/commits/8a2a094c4e90958b7ebef7722d6b4bbb1b2c879c
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See inciting build failure: https://i.ckie.dev/u4A04dw.txt. This should
be in the same PR as my commit bumping spotdl.
---
 pkgs/development/python-modules/pykakasi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pykakasi/default.nix b/pkgs/development/python-modules/pykakasi/default.nix
index 385239b5ad52..9d70dd69f92c 100644
--- a/pkgs/development/python-modules/pykakasi/default.nix
+++ b/pkgs/development/python-modules/pykakasi/default.nix
@@ -9,6 +9,7 @@
 , pytestCheckHook
 , pythonOlder
 , setuptools-scm
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -34,6 +35,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     jaconv
     deprecated
+    setuptools # imports pkg_resources
   ] ++ lib.optionals (pythonOlder "3.8") [
     importlib-metadata
   ];
