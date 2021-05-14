From: "J. Neto" <jnetod@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scite: 4.0.5 -> 5.0.2
Date: Fri, 14 May 2021 05:37:36 +0000
Message-ID: <122952.patch.06fe16f289f2@nixpkgs.nixlore.dev>
In-Reply-To: <122952@nixpkgs.nixlore.dev>
References: <122952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122952/commits/06fe16f289f25d97b989ce877c8a39703b98e8fa
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/scite/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/scite/default.nix b/pkgs/applications/editors/scite/default.nix
index 3d6ec9ece9c7..ab0fef9be268 100644
--- a/pkgs/applications/editors/scite/default.nix
+++ b/pkgs/applications/editors/scite/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation {
   pname = "scite";
-  version = "4.0.5";
+  version = "5.0.2";
 
   src = fetchurl {
-    url = "https://www.scintilla.org/scite405.tgz";
-    sha256 = "0h16wk2986nkkhhdv5g4lxlcn02qwyja24x1r6vf02r1hf46b9q2";
+    url = "https://www.scintilla.org/scite502.tgz";
+    sha256 = "00n2gr915f7kvp2250dzn6n0p6lhr6qdlm1m7y2xi6qrrky0bpan";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -14,6 +14,8 @@ stdenv.mkDerivation {
   sourceRoot = "scintilla/gtk";
 
   buildPhase = ''
+    make
+    cd ../../lexilla/src
     make
     cd ../../scite/gtk
     make prefix=$out/
