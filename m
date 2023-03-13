From: "xEgoist" <egoist@egoistic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dc3dd: update description and formatting
Date: Mon, 13 Mar 2023 10:49:23 +0000
Message-ID: <220975.patch.23aa3a24fd5f@nixpkgs.nixlore.dev>
In-Reply-To: <220975@nixpkgs.nixlore.dev>
References: <220975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220975/commits/23aa3a24fd5f052c5631ca2b384c108adc29b1b3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/dc3dd/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/system/dc3dd/default.nix b/pkgs/tools/system/dc3dd/default.nix
index d64d0d454e42..9a736b980c67 100644
--- a/pkgs/tools/system/dc3dd/default.nix
+++ b/pkgs/tools/system/dc3dd/default.nix
@@ -6,19 +6,17 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "mirror://sourceforge/dc3dd/dc3dd-${version}.zip";
-    sha256 = "pYr9A9444yC0nYDOf9oDGqgzgQ5Qgtt+J4M7J35HpQg=";
+    hash = "sha256-pYr9A9444yC0nYDOf9oDGqgzgQ5Qgtt+J4M7J35HpQg=";
   };
+
   preConfigure = "chmod +x ./configure";
-  configureFlags = [
-  "--infodir=$info/share/info"
-  ] ++ (if stdenv.isDarwin then ["gl_cv_func_stpncpy=yes"] else []);
-  meta = with lib; {
-    description = "A patch to the GNU dd program, this version has several features intended for forensic acquisition of data.";
+  configureFlags =
+    (if stdenv.isDarwin then [ "gl_cv_func_stpncpy=yes" ] else [ ]);
 
+  meta = with lib; {
+    description = "Tool for forensic acquisition of data";
     homepage = "https://sourceforge.net/projects/dc3dd/";
-
-    license = licenses.gpl3;
-
+    license = licenses.gpl3Plus;
     platforms = platforms.all;
     maintainers = with maintainers; [ xEgoist ];
   };
