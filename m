From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.espeak-phonemizer: 1.1.0 -> 1.2.0
Date: Mon, 10 Apr 2023 01:14:13 +0000
Message-ID: <225528.patch.55d00b7d20f5@nixpkgs.nixlore.dev>
In-Reply-To: <225528@nixpkgs.nixlore.dev>
References: <225528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225528/commits/55d00b7d20f5ad644d6afd7eb8f6359e4ccc5b7b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/espeak-phonemizer/releases/tag/v1.2.0
---
 .../python-modules/espeak-phonemizer/cdll.patch           | 8 ++------
 .../python-modules/espeak-phonemizer/default.nix          | 6 ++----
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/espeak-phonemizer/cdll.patch b/pkgs/development/python-modules/espeak-phonemizer/cdll.patch
index 3ce5df122d50..48207c3f95d0 100644
--- a/pkgs/development/python-modules/espeak-phonemizer/cdll.patch
+++ b/pkgs/development/python-modules/espeak-phonemizer/cdll.patch
@@ -1,15 +1,11 @@
 diff --git a/espeak_phonemizer/__init__.py b/espeak_phonemizer/__init__.py
-index a09472e..730a7f9 100644
+index 44cd943..adeaeba 100644
 --- a/espeak_phonemizer/__init__.py
 +++ b/espeak_phonemizer/__init__.py
-@@ -163,14 +163,10 @@ class Phonemizer:
+@@ -150,11 +150,7 @@ class Phonemizer:
              # Already initialized
              return
  
--        self.libc = ctypes.cdll.LoadLibrary("libc.so.6")
-+        self.libc = ctypes.cdll.LoadLibrary("@libc@")
-         self.libc.open_memstream.restype = ctypes.POINTER(ctypes.c_char)
- 
 -        try:
 -            self.lib_espeak = ctypes.cdll.LoadLibrary("libespeak-ng.so")
 -        except OSError:
diff --git a/pkgs/development/python-modules/espeak-phonemizer/default.nix b/pkgs/development/python-modules/espeak-phonemizer/default.nix
index d8c5ba1bb644..2398f421e0da 100644
--- a/pkgs/development/python-modules/espeak-phonemizer/default.nix
+++ b/pkgs/development/python-modules/espeak-phonemizer/default.nix
@@ -2,27 +2,25 @@
 , buildPythonPackage
 , fetchFromGitHub
 , substituteAll
-, glibc
 , espeak-ng
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "espeak-phonemizer";
-  version = "1.1.0";
+  version = "1.2.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "espeak-phonemizer";
     rev = "refs/tags/v${version}";
-    hash = "sha256-qnJtS5iIARdg+umolzLHT3/nLon9syjxfTnMWHOmYPU=";
+    hash = "sha256-FiajWpxSDRxTiCj8xGHea4e0voqOvaX6oQYB72FkVbw=";
   };
 
   patches = [
     (substituteAll {
       src = ./cdll.patch;
-      libc = "${lib.getLib glibc}/lib/libc.so.6";
       libespeak_ng = "${lib.getLib espeak-ng}/lib/libespeak-ng.so";
     })
   ];
