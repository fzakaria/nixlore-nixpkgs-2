From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pypdf2: add pythonImportsCheck
Date: Sun, 18 Sep 2022 10:53:43 +0000
Message-ID: <191781.patch.1663dfa1de3b@nixpkgs.nixlore.dev>
In-Reply-To: <191781@nixpkgs.nixlore.dev>
References: <191781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191781/commits/1663dfa1de3b96e199232df5437ab2a495c36144
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypdf2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf2/default.nix b/pkgs/development/python-modules/pypdf2/default.nix
index 37d23ff32461..18cd8dcec572 100644
--- a/pkgs/development/python-modules/pypdf2/default.nix
+++ b/pkgs/development/python-modules/pypdf2/default.nix
@@ -5,7 +5,6 @@
 , glibcLocales
 , typing-extensions
 , unittestCheckHook
-, isPy3k
 }:
 
 buildPythonPackage rec {
@@ -24,11 +23,12 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  # Tests broken on Python 3.x
-  #doCheck = !(isPy3k);
-
   checkInputs = [ unittestCheckHook ];
 
+  pythonImportsCheck = [
+    "PyPDF2"
+  ];
+
   meta = with lib; {
     description = "A Pure-Python library built as a PDF toolkit";
     homepage = "https://github.com/py-pdf/PyPDF2";
