From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cairosvg: apply patch for CVE-2023-27586
Date: Tue, 28 Mar 2023 19:28:57 +0000
Message-ID: <223623.patch.76ccb80b90f4@nixpkgs.nixlore.dev>
In-Reply-To: <223623@nixpkgs.nixlore.dev>
References: <223623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223623/commits/76ccb80b90f40b7dee8d5ac4c338d5f30e870d8b
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kozea/CairoSVG/security/advisories/GHSA-rwmf-w63j-p7gv
---
 pkgs/development/python-modules/cairosvg/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
index df6600e3faac..5f0dc1c9dd67 100644
--- a/pkgs/development/python-modules/cairosvg/default.nix
+++ b/pkgs/development/python-modules/cairosvg/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , isPy3k
 , cairocffi
 , cssselect2
@@ -20,6 +21,14 @@ buildPythonPackage rec {
     sha256 = "sha256-sLmSnPXboAUXjXRqgDb88AJVUPSYylTbYYczIjhHg7w=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-27586.patch";
+      url = "https://github.com/Kozea/CairoSVG/commit/12d31c653c0254fa9d9853f66b04ea46e7397255.patch";
+      hash = "sha256-6ElTepPjEmhbv59jkzTnw+qhY7JlqS/lToIzZtfkh08=";
+    })
+  ];
+
   propagatedBuildInputs = [ cairocffi cssselect2 defusedxml pillow tinycss2 ];
 
   propagatedNativeBuildInputs = [ cairocffi ];
