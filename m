From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3.pkgs.doc8: add build dependencies
Date: Tue, 01 Aug 2023 09:33:48 +0000
Message-ID: <246529.patch.d6368e7aad98@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/d6368e7aad98906ecc9d64b7e35fc74c8c48355b
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doc8/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/doc8/default.nix b/pkgs/development/python-modules/doc8/default.nix
index 5abb1f6d2ab0..1d9fbad14f0d 100644
--- a/pkgs/development/python-modules/doc8/default.nix
+++ b/pkgs/development/python-modules/doc8/default.nix
@@ -8,8 +8,11 @@
 , pytestCheckHook
 , pythonOlder
 , restructuredtext_lint
+, setuptools
 , setuptools-scm
+, setuptools-scm-git-archive
 , stevedore
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -25,7 +28,10 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
+    setuptools
     setuptools-scm
+    setuptools-scm-git-archive
+    wheel
   ];
 
   buildInputs = [
