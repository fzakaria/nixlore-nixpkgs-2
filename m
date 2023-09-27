From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.chainer: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:26 +0000
Message-ID: <257527.patch.d2fb737e37a2@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/d2fb737e37a20fe506d410d7aa3ad69b795aa1c8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chainer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/chainer/default.nix b/pkgs/development/python-modules/chainer/default.nix
index 1f5be76e2d21..7def0f305029 100644
--- a/pkgs/development/python-modules/chainer/default.nix
+++ b/pkgs/development/python-modules/chainer/default.nix
@@ -10,6 +10,7 @@
 , protobuf
 , pytestCheckHook
 , pythonOlder
+, setuptools
 , six
 , typing-extensions
 }:
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    setuptools # needed for 'pkg_resources'
     filelock
     numpy
     protobuf
