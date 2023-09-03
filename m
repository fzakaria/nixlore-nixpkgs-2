From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/53] python3Packages.pymdown-extensions: add patch for CVE-2023-32309
Date: Sun, 03 Sep 2023 06:13:15 +0000
Message-ID: <253053.patch.e619c23e3fc3@nixpkgs.nixlore.dev>
In-Reply-To: <253053@nixpkgs.nixlore.dev>
References: <253053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253053/commits/e619c23e3fc3b24b3c0a549f6fac4ff458da1ceb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymdown-extensions/default.nix            | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/development/python-modules/pymdown-extensions/default.nix b/pkgs/development/python-modules/pymdown-extensions/default.nix
index 05da3476ea618..d4d1a75b9b6fd 100644
--- a/pkgs/development/python-modules/pymdown-extensions/default.nix
+++ b/pkgs/development/python-modules/pymdown-extensions/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , hatchling
 , pytestCheckHook
 , markdown
@@ -48,6 +49,28 @@ buildPythonPackage rec {
     hash = "sha256-ld3NuBTjDJUN4ZK+eTwmmfzcB8XCtg8xaLMECo95+Cg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-32309.part-1.patch";
+      url = "https://github.com/facelessuser/pymdown-extensions/commit/b7bb4878d6017c03c8dc97c42d8d3bb6ee81db9d.patch";
+      excludes = [
+        "docs/src/markdown/about/changelog.md"
+        "docs/src/markdown/extensions/snippets.md"
+        "pymdownx/__meta__.py"
+      ];
+      hash = "sha256-JQRgtTfcy9Hrzj84dIxvz7Fpzv3JYKbil6B3BUPIkMw=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-32309.part-2.patch";
+      url = "https://github.com/facelessuser/pymdown-extensions/commit/7c13bda5b7793b172efd1abb6712e156a83fe07d.patch";
+      excludes = [
+        "docs/src/markdown/about/changelog.md"
+        "pymdownx/__meta__.py"
+      ];
+      hash = "sha256-3lVz2Ezw0fM2QVA6dfKllwpfDbEKl+YSoy2DHuUGIjY=";
+    })
+  ];
+
   nativeBuildInputs = [ hatchling ];
 
   propagatedBuildInputs = [ markdown pygments ];
