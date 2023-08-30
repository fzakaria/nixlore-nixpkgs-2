From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.recordlinkage: add missing build dependencies
Date: Wed, 30 Aug 2023 13:11:41 +0000
Message-ID: <252342.patch.69e807a07828@nixpkgs.nixlore.dev>
In-Reply-To: <252342@nixpkgs.nixlore.dev>
References: <252342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252342/commits/69e807a0782851f752a0941a2eac83b053d5d1ed
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/recordlinkage/default.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/recordlinkage/default.nix b/pkgs/development/python-modules/recordlinkage/default.nix
index 8c911b2826053..cbe14264555c5 100644
--- a/pkgs/development/python-modules/recordlinkage/default.nix
+++ b/pkgs/development/python-modules/recordlinkage/default.nix
@@ -12,6 +12,9 @@
 , pytest
 , scikit-learn
 , scipy
+, setuptools
+, setuptools-scm
+, wheel
 , pythonOlder
 }:
 
@@ -21,11 +24,18 @@ buildPythonPackage rec {
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-7NoMEN/xOLFwaBXeMysShfZwrn6MzpJZYhNQHVieaqQ=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
   propagatedBuildInputs = [
     pyarrow
     jellyfish
