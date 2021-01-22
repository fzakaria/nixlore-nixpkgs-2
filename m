From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.hypothesis: 5.30.0 -> 6.0.2
Date: Fri, 22 Jan 2021 16:09:01 +0000
Message-ID: <110507.patch.35a0af3d3933@nixpkgs.nixlore.dev>
In-Reply-To: <110507@nixpkgs.nixlore.dev>
References: <110507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110507/commits/35a0af3d3933cba0caa888d890f31c368e6b7902
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index dac4ca43fc91..98f539f0bc04 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
   # pytz fake_factory django numpy pytest
   # If you need these, you can just add them to your environment.
 
-  version = "5.30.0";
+  version = "6.0.2";
   pname = "hypothesis";
 
   # Use github tarballs that includes tests
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "HypothesisWorks";
     repo = "hypothesis-python";
     rev = "hypothesis-python-${version}";
-    sha256 = "0fmc4jfaksr285fjhp18ibj2rr8cxmbd0pwx370r5wf8jnhm6jb3";
+    sha256 = "1iy3v03jfafm7w5r6hp6izzg7lw3i144nvvq113ais52rm6xhn96";
   };
 
   postUnpack = "sourceRoot=$sourceRoot/hypothesis-python";
@@ -33,6 +33,7 @@ buildPythonPackage rec {
   inherit doCheck;
 
   checkPhase = ''
+    HOME=$TMPDIR
     rm tox.ini # This file changes how py.test runs and breaks it
     py.test tests/cover
   '';
