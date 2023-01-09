From: "nviets" <nathan.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added arguments to set Rprofite.site and Renviron.site in rWrapper and rstudioWrapper
Date: Mon, 09 Jan 2023 06:10:25 +0000
Message-ID: <209833.patch.612b71e98a45@nixpkgs.nixlore.dev>
In-Reply-To: <209833@nixpkgs.nixlore.dev>
References: <209833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209833/commits/612b71e98a454350b8118dbb011a9a872ce640b1
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/r-modules/wrapper-rstudio.nix | 26 ++++++++++++++++++-
 pkgs/development/r-modules/wrapper.nix        | 24 ++++++++++++++++-
 pkgs/top-level/all-packages.nix               |  4 +++
 3 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
index b20b61d6c58d..eaf8914e4536 100644
--- a/pkgs/development/r-modules/wrapper-rstudio.nix
+++ b/pkgs/development/r-modules/wrapper-rstudio.nix
@@ -4,11 +4,32 @@
 , rstudio
 , makeWrapper
 , wrapQtAppsHook
+, writeTextDir
+, symlinkJoin
 , recommendedPackages
 , packages
 , fontconfig
+, rprofileSite
+, renvironSite
 }:
-
+let
+  rprofile-site = writeTextDir "Rprofile.site" ''
+      # Rprofile.site
+      # See https://stat.ethz.ch/R-manual/R-devel/library/base/html/Startup.html
+      # See https://support.posit.co/hc/en-us/articles/360047157094-Managing-R-with-Rprofile-Renviron-Rprofile-site-Renviron-site-rsession-conf-and-repos-conf
+      ${rprofileSite}
+    '';
+  renviron-site = writeTextDir "Renviron.site" ''
+      # Renviron.site
+      # See https://stat.ethz.ch/R-manual/R-devel/library/base/html/Startup.html
+      # See https://support.posit.co/hc/en-us/articles/360047157094-Managing-R-with-Rprofile-Renviron-Rprofile-site-Renviron-site-rsession-conf-and-repos-conf
+      ${renvironSite}
+    '';
+  rsetup = symlinkJoin {
+    name = "r-initialization";
+    paths = [ rprofile-site renviron-site ];
+  };
+in
 runCommand (rstudio.name + "-wrapper")
 {
   preferLocalBuild = true;
@@ -38,6 +59,9 @@ runCommand (rstudio.name + "-wrapper")
       echo -n $R_LIBS_SITE | sed -e 's/:/", "/g' >> $out/$fixLibsR
       echo -n "\"))" >> $out/$fixLibsR
       echo >> $out/$fixLibsR
+      makeWrapper "${R}/bin/R" "$out/bin/R" \
+        --set "R_PROFILE" "${rsetup}/Rprofile.site" \
+        --set "R_ENVIRON" "${rsetup}/Renviron.site"
     '' +
     (if
       rstudio.server then ''
diff --git a/pkgs/development/r-modules/wrapper.nix b/pkgs/development/r-modules/wrapper.nix
index 12704149666c..60a1b1a26f85 100644
--- a/pkgs/development/r-modules/wrapper.nix
+++ b/pkgs/development/r-modules/wrapper.nix
@@ -1,4 +1,22 @@
-{ symlinkJoin, R, makeWrapper, recommendedPackages, packages }:
+{ symlinkJoin, R, writeTextDir, makeWrapper, recommendedPackages, packages, rprofileSite, renvironSite }:
+let
+  rprofile-site = writeTextDir "Rprofile.site" ''
+      # Rprofile.site
+      # See https://stat.ethz.ch/R-manual/R-devel/library/base/html/Startup.html
+      # See https://support.posit.co/hc/en-us/articles/360047157094-Managing-R-with-Rprofile-Renviron-Rprofile-site-Renviron-site-rsession-conf-and-repos-conf
+      ${rprofileSite}
+    '';
+  renviron-site = writeTextDir "Renviron.site" ''
+      # Renviron.site
+      # See https://stat.ethz.ch/R-manual/R-devel/library/base/html/Startup.html
+      # See https://support.posit.co/hc/en-us/articles/360047157094-Managing-R-with-Rprofile-Renviron-Rprofile-site-Renviron-site-rsession-conf-and-repos-conf
+      ${renvironSite}
+    '';
+  rsetup = symlinkJoin {
+    name = "r-initialization";
+    paths = [ rprofile-site renviron-site ];
+  };
+in
 symlinkJoin {
   name = R.name + "-wrapper";
   preferLocalBuild = true;
@@ -17,6 +35,10 @@ symlinkJoin {
       makeWrapper "${R}/bin/$exe" "$out/bin/$exe" \
         --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE"
     done
+
+    makeWrapper "${R}/bin/R" "$out/bin/R" \
+      --set "R_PROFILE" "${rsetup}/Rprofile.site" \
+      --set "R_ENVIRON" "${rsetup}/Renviron.site"
   '';
 
   # Make the list of recommended R packages accessible to other packages such as rpy2
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f06f9954184..a181890348a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23716,6 +23716,8 @@ with pkgs;
     ];
     # Override this attribute to register additional libraries.
     packages = [];
+    rprofileSite = "";
+    renvironSite = "";
   };
 
   rstudioWrapper = libsForQt5.callPackage ../development/r-modules/wrapper-rstudio.nix {
@@ -23725,6 +23727,8 @@ with pkgs;
     ];
     # Override this attribute to register additional libraries.
     packages = [];
+    rprofileSite = "";
+    renvironSite = "";
   };
 
   rstudioServerWrapper = rstudioWrapper.override { rstudio = rstudio-server; };
