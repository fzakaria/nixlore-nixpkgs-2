From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] Add dependency on `rich`
Date: Sat, 10 Dec 2022 09:52:09 +0000
Message-ID: <205430.patch.c38900f57f7a@nixpkgs.nixlore.dev>
In-Reply-To: <205430@nixpkgs.nixlore.dev>
References: <205430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205430/commits/c38900f57f7a76526ab88b4fc52eebca3536d357
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/executing/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/executing/default.nix b/pkgs/development/python-modules/executing/default.nix
index 749561769e61..956cf6b37c57 100644
--- a/pkgs/development/python-modules/executing/default.nix
+++ b/pkgs/development/python-modules/executing/default.nix
@@ -5,6 +5,8 @@
 , setuptools-scm
 , pytestCheckHook
 , littleutils
+, pythonAtLeast
+, rich
 }:
 
 buildPythonPackage rec {
@@ -31,6 +33,8 @@ buildPythonPackage rec {
     pytestCheckHook
     asttokens
     littleutils
+  ] ++ lib.optionals (pythonAtLeast "3.11") [
+    rich
   ];
 
   pythonImportsCheck = [
