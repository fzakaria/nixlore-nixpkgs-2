From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/69] python310Packages.tidyexc: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:21:01 +0000
Message-ID: <251880.patch.c7526419d1c9@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/c7526419d1c9ac96ee86fe25ac5710c0b0524644
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tidyexc/default.nix          | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tidyexc/default.nix b/pkgs/development/python-modules/tidyexc/default.nix
index b4f7ed0ef5825..f5e712057e2e5 100644
--- a/pkgs/development/python-modules/tidyexc/default.nix
+++ b/pkgs/development/python-modules/tidyexc/default.nix
@@ -1,13 +1,15 @@
 { lib
 , buildPythonPackage
+, fetchpatch
 , fetchPypi
+, flit-core
 , pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "tidyexc";
   version = "0.10.0";
-  format = "flit";
+  format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
@@ -16,6 +18,19 @@ buildPythonPackage rec {
     sha256 = "1gl1jmihafawg7hvnn4xb20vd2x5qpvca0m1wr2gk0m2jj42yiq6";
   };
 
+  patches = [
+    # https://github.com/kalekundert/tidyexc/pull/5
+    (fetchpatch {
+      name = "replace-flit-with-flit-core.patch";
+      url = "https://github.com/kalekundert/tidyexc/commit/73d0130cf4886b63a2b43aa4046e3fc95428ae48.patch";
+      hash = "sha256-Lz/yYfipGQswwhXS+XNFzPKjyddn2vJ6bUZRQIxHhUM=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+
   pythonImportsCheck = [
     "tidyexc"
   ];
