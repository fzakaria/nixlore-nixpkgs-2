From: "Phosu Parsons" <38191182+phossil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] clasp-common-lisp: fix meta
Date: Sun, 06 Feb 2022 01:44:16 +0000
Message-ID: <158314.patch.74b64affa715@nixpkgs.nixlore.dev>
In-Reply-To: <158314@nixpkgs.nixlore.dev>
References: <158314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158314/commits/74b64affa7154a2eb657081ea7cf18a1e50c0769
X-GitHub-Login: phossil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/clasp/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
index 4f327ac1904b..be2fd20fcc34 100644
--- a/pkgs/development/compilers/clasp/default.nix
+++ b/pkgs/development/compilers/clasp/default.nix
@@ -426,14 +426,15 @@ stdenv.mkDerivation rec {
     cd build
   '';
 
+  # Long build, high RAM requirement
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = with lib; {
     description =
       "A Common Lisp implementation based on LLVM with C++ integration";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ raskin phossil OPNA2608 ];
-    platforms = lib.platforms.linux;
-    # Long build, high RAM requirement
-    requiredSystemFeatures = [ "big-parallel" ];
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ raskin phossil OPNA2608 ];
+    platforms = platforms.linux;
     homepage = "https://clasp-developers.github.io/";
   };
 }
