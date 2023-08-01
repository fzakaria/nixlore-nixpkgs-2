From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3.pkgs.afdko: fix build dependency constraints
Date: Tue, 01 Aug 2023 09:33:02 +0000
Message-ID: <246529.patch.c8fc0910e541@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/c8fc0910e5418632a2da7d47fd425382eb93bde3
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/afdko/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index dc14fdf51ac6..e8dccad7a9c4 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -22,6 +22,7 @@
 , tqdm
 , setuptools-scm
 , scikit-build
+, wheel
 , cmake
 , antlr4_9
 , libxml2
@@ -47,6 +48,7 @@ buildPythonPackage rec {
     setuptools-scm
     scikit-build
     cmake
+    wheel
   ];
 
   buildInputs = [
@@ -62,6 +64,14 @@ buildPythonPackage rec {
     ./use-dynamic-system-antlr4-runtime.patch
   ];
 
+  # 1. We don't need the cmake PyPI package.
+  # 2. We build using cmake instead of ninja.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"cmake",' "" \
+      --replace '"ninja"' ""
+  '';
+
   # setup.py will always (re-)execute cmake in buildPhase
   dontConfigure = true;
 
