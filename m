From: "Mathnerd314" <mathnerd314.gph+hs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] noto-tools: adjust dependencies to allow running notodiff
Date: Tue, 26 Apr 2022 01:50:33 +0000
Message-ID: <170355.patch.b09af7fc0716@nixpkgs.nixlore.dev>
In-Reply-To: <170355@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355/commits/b09af7fc07164c3f0a8f8721053e48d6f5ad0465
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/noto-fonts/tools.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/noto-fonts/tools.nix b/pkgs/data/fonts/noto-fonts/tools.nix
index 7d850ef71667..d43432c8ed57 100644
--- a/pkgs/data/fonts/noto-fonts/tools.nix
+++ b/pkgs/data/fonts/noto-fonts/tools.nix
@@ -3,7 +3,7 @@
 , defcon, fontmath, fontparts, fontpens, fonttools, lxml
 , mutatormath, pathspec, psautohint, pyclipper, pytz, regex, scour
 , toml, typed-ast, ufonormalizer, ufoprocessor, unicodedata2, zopfli
-, pillow, six, bash, setuptools-scm }:
+, pillow, six, bash, setuptools-scm, setuptools }:
 
 buildPythonPackage rec {
   pname = "nototools";
@@ -40,11 +40,13 @@ buildPythonPackage rec {
     lxml
     mutatormath
     pathspec
+    pillow
     psautohint
     pyclipper
     pytz
     regex
     scour
+    setuptools
     toml
     typed-ast
     ufonormalizer
@@ -54,7 +56,6 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    pillow
     six
     bash
   ];
