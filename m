From: "nviets" <nathan.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rstudio's wrapper now points to rWrapper instead of R to inherit .site files set in rWrapper. The goal is to synchronize the R environments of the IDE and CLI. Build but untested, WIP.
Date: Mon, 09 Jan 2023 06:10:27 +0000
Message-ID: <209833.patch.ae07707cbac4@nixpkgs.nixlore.dev>
In-Reply-To: <209833@nixpkgs.nixlore.dev>
References: <209833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209833/commits/ae07707cbac48481557b8f9f2b20625d9655581c
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/r-modules/wrapper-rstudio.nix | 28 ++-----------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 2 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
index eaf8914e4536..389b9c83e24e 100644
--- a/pkgs/development/r-modules/wrapper-rstudio.nix
+++ b/pkgs/development/r-modules/wrapper-rstudio.nix
@@ -1,35 +1,14 @@
 { lib
 , runCommand
-, R
+, rWrapper
 , rstudio
 , makeWrapper
 , wrapQtAppsHook
-, writeTextDir
 , symlinkJoin
 , recommendedPackages
 , packages
 , fontconfig
-, rprofileSite
-, renvironSite
 }:
-let
-  rprofile-site = writeTextDir "Rprofile.site" ''
-      # Rprofile.site
-      # See https://stat.ethz.ch/R-manual/R-devel/library/base/html/Startup.html
-      # See https://support.posit.co/hc/en-us/articles/360047157094-Managing-R-with-Rprofile-Renviron-Rprofile-site-Renviron-site-rsession-conf-and-repos-conf
-      ${rprofileSite}
-    '';
-  renviron-site = writeTextDir "Renviron.site" ''
-      # Renviron.site
-      # See https://stat.ethz.ch/R-manual/R-devel/library/base/html/Startup.html
-      # See https://support.posit.co/hc/en-us/articles/360047157094-Managing-R-with-Rprofile-Renviron-Rprofile-site-Renviron-site-rsession-conf-and-repos-conf
-      ${renvironSite}
-    '';
-  rsetup = symlinkJoin {
-    name = "r-initialization";
-    paths = [ rprofile-site renviron-site ];
-  };
-in
 runCommand (rstudio.name + "-wrapper")
 {
   preferLocalBuild = true;
@@ -38,7 +17,7 @@ runCommand (rstudio.name + "-wrapper")
   nativeBuildInputs = [ (if rstudio.server then makeWrapper else wrapQtAppsHook) ];
   dontWrapQtApps = true;
 
-  buildInputs = [ R rstudio ] ++ recommendedPackages ++ packages;
+  buildInputs = [ rWrapper rstudio ] ++ recommendedPackages ++ packages;
 
   # rWrapper points R to a specific set of packages by using a wrapper
   # (as in https://nixos.org/nixpkgs/manual/#r-packages) which sets
@@ -59,9 +38,6 @@ runCommand (rstudio.name + "-wrapper")
       echo -n $R_LIBS_SITE | sed -e 's/:/", "/g' >> $out/$fixLibsR
       echo -n "\"))" >> $out/$fixLibsR
       echo >> $out/$fixLibsR
-      makeWrapper "${R}/bin/R" "$out/bin/R" \
-        --set "R_PROFILE" "${rsetup}/Rprofile.site" \
-        --set "R_ENVIRON" "${rsetup}/Renviron.site"
     '' +
     (if
       rstudio.server then ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a181890348a3..2a62b8d23ac2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23727,8 +23727,6 @@ with pkgs;
     ];
     # Override this attribute to register additional libraries.
     packages = [];
-    rprofileSite = "";
-    renvironSite = "";
   };
 
   rstudioServerWrapper = rstudioWrapper.override { rstudio = rstudio-server; };
