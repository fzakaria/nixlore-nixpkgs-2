From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.cattrs: fix test for updated attrs
Date: Sun, 14 Aug 2022 20:18:19 +0000
Message-ID: <186704.patch.801657923368@nixpkgs.nixlore.dev>
In-Reply-To: <186704@nixpkgs.nixlore.dev>
References: <186704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186704/commits/8016579233687820a628dc678b65343b72c69915
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cattrs/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
index a6355e198849..4f9ddb2823f3 100644
--- a/pkgs/development/python-modules/cattrs/default.nix
+++ b/pkgs/development/python-modules/cattrs/default.nix
@@ -2,6 +2,7 @@
 , attrs
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , exceptiongroup
 , hypothesis
 , immutables
@@ -32,6 +33,15 @@ buildPythonPackage rec {
     hash = "sha256-C8uIsewpgJfB1yYckWTwF5K32+2AAOrxFKB9I18RENg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "update-attrs.patch";
+      url = "https://github.com/python-attrs/cattrs/commit/290d162a589acf10ea63b825b7b283e23ca7698a.patch";
+      hash = "sha256-n6c3qVg9umGKAxeTALq3QTJgO9DIj3SY0ZHhtsDeW94=";
+      includes = ["tests/test_validation.py"];
+    })
+  ];
+
   nativeBuildInputs = [
     poetry-core
   ];
