From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pypandoc: add pythonImportsCheck
Date: Wed, 16 Nov 2022 16:32:17 +0000
Message-ID: <201517.patch.29d51a6baff3@nixpkgs.nixlore.dev>
In-Reply-To: <201517@nixpkgs.nixlore.dev>
References: <201517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201517/commits/29d51a6baff3bc52b28cade0fbe60a9bf2d50e1b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypandoc/default.nix          | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
index 2b2793e535e8..87cfe2708dfd 100644
--- a/pkgs/development/python-modules/pypandoc/default.nix
+++ b/pkgs/development/python-modules/pypandoc/default.nix
@@ -1,11 +1,19 @@
-{ lib, substituteAll, buildPythonPackage, fetchFromGitHub
-, pandoc, pandocfilters, texlive
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pandoc
+, pandocfilters
+, pythonOlder
+, substituteAll
+, texlive
 }:
 
 buildPythonPackage rec {
   pname = "pypandoc";
   version = "1.10";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "JessicaTegner";
     repo = pname;
@@ -27,6 +35,10 @@ buildPythonPackage rec {
     pandocfilters
   ];
 
+  pythonImportsCheck = [
+    "pypandoc"
+  ];
+
   meta = with lib; {
     description = "Thin wrapper for pandoc";
     homepage = "https://github.com/JessicaTegner/pypandoc";
