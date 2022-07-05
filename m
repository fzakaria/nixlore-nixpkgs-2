From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyuv: backport python3.10 build fix
Date: Tue, 05 Jul 2022 17:31:24 +0000
Message-ID: <180262.patch.68dfdd97d56f@nixpkgs.nixlore.dev>
In-Reply-To: <180262@nixpkgs.nixlore.dev>
References: <180262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180262/commits/68dfdd97d56f52dfd3f94330f5ac31e7ee4bcdb5
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(There's no upstream issue about it yet, but pyuv fails to build against
python3.11, so keep the "disabled" attribute for that.)

Fixes https://github.com/NixOS/nixpkgs/issues/179857.
---
 pkgs/development/python-modules/pyuv/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyuv/default.nix b/pkgs/development/python-modules/pyuv/default.nix
index 2f1870dd1c85..fc5b04417a4f 100644
--- a/pkgs/development/python-modules/pyuv/default.nix
+++ b/pkgs/development/python-modules/pyuv/default.nix
@@ -2,13 +2,14 @@
 , buildPythonPackage
 , pythonAtLeast
 , fetchFromGitHub
+, fetchpatch
 , libuv
 }:
 
 buildPythonPackage rec {
   pname = "pyuv";
   version = "1.4.0";
-  disabled = pythonAtLeast "3.10"; # https://github.com/saghul/pyuv/issues/273
+  disabled = pythonAtLeast "3.11";
 
   src = fetchFromGitHub {
     owner = "saghul";
@@ -17,6 +18,14 @@ buildPythonPackage rec {
     sha256 = "1wiwwdylz66lfsjh6p4iv7pfhzvnhwjk332625njizfhz3gq9fwr";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-build-with-python3.10.patch";
+      url = "https://github.com/saghul/pyuv/commit/8bddcc27052017b5b9cb89c24dbfdf06737b0dd3.patch";
+      sha256 = "sha256-J/3ky64Ff+gYpN3ksFLNuZ5xgPbBkyOl4LTY6fiHAgk=";
+    })
+  ];
+
   setupPyBuildFlags = [ "--use-system-libuv" ];
 
   buildInputs = [ libuv ];
