From: "nviets" <nathan.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] moved R_PROFILE and R_ENVIRON to the main wrapper for Rscript
Date: Mon, 09 Jan 2023 06:10:26 +0000
Message-ID: <209833.patch.36d7ac87c42a@nixpkgs.nixlore.dev>
In-Reply-To: <209833@nixpkgs.nixlore.dev>
References: <209833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209833/commits/36d7ac87c42a596dab1347fa8116ea65e31d9bae
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/wrapper.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/wrapper.nix b/pkgs/development/r-modules/wrapper.nix
index 60a1b1a26f85..a61db94b0c3b 100644
--- a/pkgs/development/r-modules/wrapper.nix
+++ b/pkgs/development/r-modules/wrapper.nix
@@ -33,12 +33,10 @@ symlinkJoin {
       rm "$out/bin/$exe"
 
       makeWrapper "${R}/bin/$exe" "$out/bin/$exe" \
-        --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE"
+        --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE" \
+        --set "R_PROFILE" "${rsetup}/Rprofile.site" \
+        --set "R_ENVIRON" "${rsetup}/Renviron.site"
     done
-
-    makeWrapper "${R}/bin/R" "$out/bin/R" \
-      --set "R_PROFILE" "${rsetup}/Rprofile.site" \
-      --set "R_ENVIRON" "${rsetup}/Renviron.site"
   '';
 
   # Make the list of recommended R packages accessible to other packages such as rpy2
