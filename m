From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.dask-awkward: adjust to pyarrow-13
Date: Thu, 31 Aug 2023 19:24:24 +0000
Message-ID: <252624.patch.472525b1cf36@nixpkgs.nixlore.dev>
In-Reply-To: <252624@nixpkgs.nixlore.dev>
References: <252624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252624/commits/472525b1cf361b9a0aef3e3056d0a407708dcd37
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-awkward/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
index d7ef1204bc3ee..a0ae12d7c13e3 100644
--- a/pkgs/development/python-modules/dask-awkward/default.nix
+++ b/pkgs/development/python-modules/dask-awkward/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , dask
 , fetchFromGitHub
+, fetchpatch
 , hatch-vcs
 , hatchling
 , pyarrow
@@ -25,6 +26,14 @@ buildPythonPackage rec {
     hash = "sha256-sSsd35Psf3VEydkNxtd9mSBzV23S7fRM/jhbC9T62kY=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "dask-awkward-pyarrow13-test-fixes.patch";
+      url = "https://github.com/dask-contrib/dask-awkward/commit/abe7f4504b4f926232e4d0dfa5c601d265773d85.patch";
+      hash = "sha256-IYlKTV6YasuKIJutB4cCmHeglGWUwBcvFgx1MZw4hjU=";
+    })
+  ];
+
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   pythonRelaxDeps = [
