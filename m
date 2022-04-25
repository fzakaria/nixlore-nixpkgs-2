From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ranger: add optional python dependencies
Date: Mon, 25 Apr 2022 21:30:19 +0000
Message-ID: <170328.patch.c320497d3533@nixpkgs.nixlore.dev>
In-Reply-To: <170328@nixpkgs.nixlore.dev>
References: <170328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170328/commits/c320497d353357a2d84e1b109a558cf6304c3c20
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ranger has some [optional python
dependencies](https://github.com/ranger/ranger#dependencies).
Also, for use with the rnvimr NeoVim plugin, the pynvim packgage needs
to be included.
---
 pkgs/applications/misc/ranger/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
index 4bd8a182d6f1..2739603edcdd 100644
--- a/pkgs/applications/misc/ranger/default.nix
+++ b/pkgs/applications/misc/ranger/default.nix
@@ -1,5 +1,8 @@
-{ lib, fetchFromGitHub, python3Packages, file, less, highlight
-, imagePreviewSupport ? true, w3m }:
+{ lib, fetchFromGitHub, python3Packages, file, less, highlight, w3m
+, imagePreviewSupport ? true
+, neoVimSupport ? true
+, improvedEncodingDetection ? true
+, rightToLeftTextSupport ? false}:
 
 python3Packages.buildPythonApplication rec {
   pname = "ranger";
@@ -15,8 +18,14 @@ python3Packages.buildPythonApplication rec {
   LC_ALL = "en_US.UTF-8";
 
   checkInputs = with python3Packages; [ pytestCheckHook ];
-  propagatedBuildInputs = [ file ]
-    ++ lib.optionals (imagePreviewSupport) [ python3Packages.pillow ];
+  propagatedBuildInputs = [
+    less
+    file
+  ]
+    ++ lib.optionals (imagePreviewSupport) [ python3Packages.pillow ]
+    ++ lib.optionals (neoVimSupport) [ python3Packages.pynvim ]
+    ++ lib.optionals (improvedEncodingDetection) [ python3Packages.chardet ]
+    ++ lib.optionals (rightToLeftTextSupport) [ python3Packages.python-bidi ];
 
   preConfigure = ''
     ${lib.optionalString (highlight != null) ''
