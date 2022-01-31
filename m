From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] biblatex-check: 2019-11-09 -> 1.0.0 (+patches)
Date: Mon, 31 Jan 2022 22:18:33 +0000
Message-ID: <157597.patch.bb81b2bbf458@nixpkgs.nixlore.dev>
In-Reply-To: <157597@nixpkgs.nixlore.dev>
References: <157597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157597/commits/bb81b2bbf4580e161d8131d5fd377175a41ff97d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/biblatex-check/default.nix    | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/biblatex-check/default.nix b/pkgs/tools/typesetting/biblatex-check/default.nix
index 63bf7cf1d71a..7725e75c27a2 100644
--- a/pkgs/tools/typesetting/biblatex-check/default.nix
+++ b/pkgs/tools/typesetting/biblatex-check/default.nix
@@ -1,18 +1,31 @@
-{ lib, stdenv, fetchFromGitHub, python3 }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, python3 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "biblatex-check";
-  version = "2019-11-09";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "Pezmc";
     repo = "BibLatex-Check";
-    rev = "2db50bf94d1480f37edf1b3619e73baf4ef85938";
-    sha256 = "1bq0yqckhssazwkivipdjmn1jpsf301i4ppyl88qhc5igx39wg25";
+    rev = "v${version}";
+    sha256 = "sha256-SNftPSwkG8mOddwHJCguyPPOjQ3/tBYFsEUbr0Z7cuk=";
   };
 
   buildInputs = [ python3 ];
 
+  patches = [
+    # Merged, but not in tagged release yet
+    (fetchpatch {
+      url = "https://github.com/Pezmc/BibLatex-Check/pull/55.patch";
+      sha256 = "sha256-W2CpYAGrWVYALe55H7Q2GtGiN+6EGU2Y3wLldFo+BAY=";
+    })
+    # Submitted
+    (fetchpatch {
+      url = "https://github.com/Pezmc/BibLatex-Check/pull/56.patch";
+      sha256 = "sha256-Xp/8HZHZMjgyl66GlLBNFslo8fVXgUE+VNvy2XHwQC8=";
+    })
+  ];
+
   strictDeps = true;
 
   installPhase = ''
