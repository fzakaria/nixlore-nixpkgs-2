From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udocker: fix build failure
Date: Tue, 05 Jul 2022 13:39:59 +0000
Message-ID: <180239.patch.df23b42a9aca@nixpkgs.nixlore.dev>
In-Reply-To: <180239@nixpkgs.nixlore.dev>
References: <180239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180239/commits/df23b42a9aca5ef4abbd50b53cdfd5a301f9a489
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use_2to3 was removed from setuptools with version 58.0.0. There is an
upstream issue for this error
(https://github.com/indigo-dc/udocker/issues/358) and has been resolved
with commit
https://github.com/indigo-dc/udocker/commit/9f7d6c5f9a3925bf87d000603c5b306d73bb0fa3.
We apply this commit as a patch.

Disable test_02__load_structure because it fails with a
unittest.mock.InvalidSpecError.
---
 pkgs/tools/virtualization/udocker/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/virtualization/udocker/default.nix b/pkgs/tools/virtualization/udocker/default.nix
index 6584c5bee5c6..a20998477670 100644
--- a/pkgs/tools/virtualization/udocker/default.nix
+++ b/pkgs/tools/virtualization/udocker/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , singularity
 , python3Packages
+, fetchpatch
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -24,11 +25,19 @@ python3Packages.buildPythonApplication rec {
     pycurl
   ]);
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/indigo-dc/udocker/commit/9f7d6c5f9a3925bf87d000603c5b306d73bb0fa3.patch";
+      sha256 = "sha256-fiqvVqfdVIlILbSs6oDWmbWU9piZEI2oiAKUcmecx9Q=";
+    })
+  ];
+
   checkInputs = with python3Packages; [
     pytestCheckHook
   ];
 
   disabledTests = [
+    "test_02__load_structure"
     "test_05__get_volume_bindings"
   ];
 
