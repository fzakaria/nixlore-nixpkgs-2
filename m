From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.aws-lambda-builders: Fix build under setuptools 66+
Date: Sat, 25 Mar 2023 08:09:08 +0000
Message-ID: <223025.patch.4b11ab1f1238@nixpkgs.nixlore.dev>
In-Reply-To: <223025@nixpkgs.nixlore.dev>
References: <223025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223025/commits/4b11ab1f1238c8f3c00fa05af17b8b76c8211a7d
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes https://github.com/NixOS/nixpkgs/issues/223024

The build was failing due to this upstream issue: https://github.com/aws/aws-lambda-builders/issues/474
---
 .../python-modules/aws-lambda-builders/default.nix     | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/aws-lambda-builders/default.nix b/pkgs/development/python-modules/aws-lambda-builders/default.nix
index f33dae1b1b7f..59ef375a3cd4 100644
--- a/pkgs/development/python-modules/aws-lambda-builders/default.nix
+++ b/pkgs/development/python-modules/aws-lambda-builders/default.nix
@@ -2,6 +2,7 @@
 , lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , mock
 , parameterized
 , pyelftools
@@ -28,6 +29,15 @@ buildPythonPackage rec {
     six
   ];
 
+  patches = [
+    # This patch can be removed once https://github.com/aws/aws-lambda-builders/pull/475 has been merged.
+    (fetchpatch {
+      name = "setuptools-66-support";
+      url = "https://patch-diff.githubusercontent.com/raw/aws/aws-lambda-builders/pull/475.patch";
+      sha256 = "sha256-EkYQ6DNzbSnvkOads0GFwpGzeuBoLVU42THlSZNOHMc=";
+    })
+  ];
+
   nativeCheckInputs = [
     mock
     parameterized
