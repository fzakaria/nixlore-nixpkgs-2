From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hdbscan: 0.8.27 -> 0.8.28
Date: Mon, 26 Sep 2022 21:17:01 +0000
Message-ID: <193095.patch.e0e236e03e56@nixpkgs.nixlore.dev>
In-Reply-To: <193095@nixpkgs.nixlore.dev>
References: <193095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193095/commits/e0e236e03e56cf5686a5f6234171c25710c638dc
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

include patch for joblib 1.2.0 compatibility
---
 .../python-modules/hdbscan/default.nix           | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
index 9fa932c7e418..6626d1ac956d 100644
--- a/pkgs/development/python-modules/hdbscan/default.nix
+++ b/pkgs/development/python-modules/hdbscan/default.nix
@@ -13,18 +13,22 @@
 
 buildPythonPackage rec {
   pname = "hdbscan";
-  version = "0.8.27";
+  version = "0.8.28";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e3a418d0d36874f7b6a1bf0b7461f3857fc13a525fd48ba34caed2fe8973aa26";
+    sha256 = "sha256-7tr3Hy87vt/Ew42hrUiXRUzl69R5LhponJecKFPtwFo=";
   };
   patches = [
-    # This patch fixes compatibility with numpy 1.20. It will be in the next release
-    # after 0.8.27
+    # should be included in next release
     (fetchpatch {
-      url = "https://github.com/scikit-learn-contrib/hdbscan/commit/5b67a4fba39c5aebe8187a6a418da677f89a63e0.patch";
-      sha256 = "07d7jdwk0b8kgaqkifd529sarji01j1jiih7cfccc5kxmlb5py9h";
+      name = "joblib-1.2.0-compat.patch";
+      url = "https://github.com/scikit-learn-contrib/hdbscan/commit/d829c639923f6866e1917e46ddbde45b513913f3.patch";
+      excludes = [
+        "docs/basic_hdbscan.rst"
+        "docs/how_hdbscan_works.rst"
+      ];
+      sha256 = "sha256-t0D4OsHEcMwmBZM8Mk1N0uAKi6ra+TOzEks9/efsvWI=";
     })
   ];
 
