From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cmd2: don't require vim for tests
Date: Sun, 10 Jul 2022 10:06:59 +0000
Message-ID: <180956.patch.3b7df45b3cbd@nixpkgs.nixlore.dev>
In-Reply-To: <180956@nixpkgs.nixlore.dev>
References: <180956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180956/commits/3b7df45b3cbde3b62ba31c5912696eb5afcff18f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It causes a huge rebuild chain when updating vim, that affects, among
others qemu and ceph.

(cherry picked from commit b3dfc58a53dbe0352305b450c0ac2e2c1aa7e4a1)
---
 pkgs/development/python-modules/cmd2/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
index 8a7f9a5e1c8a..79cd6187ddb2 100644
--- a/pkgs/development/python-modules/cmd2/default.nix
+++ b/pkgs/development/python-modules/cmd2/default.nix
@@ -12,7 +12,6 @@
 , pythonOlder
 , setuptools-scm
 , typing-extensions
-, vim
 , wcwidth
 }:
 
@@ -47,7 +46,12 @@ buildPythonPackage rec {
     pytestCheckHook
     glibcLocales
     pytest-mock
-    vim
+  ];
+
+  disabledTests = [
+    # don't require vim for tests, it causes lots of rebuilds
+    "test_find_editor_not_specified"
+    "test_transcript"
   ];
 
   postPatch = ''
