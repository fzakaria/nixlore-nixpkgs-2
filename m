From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudioServerWrapper: inherit meta from rstudio
Date: Thu, 08 Dec 2022 09:04:55 +0000
Message-ID: <205122.patch.6469465c6bf4@nixpkgs.nixlore.dev>
In-Reply-To: <205122@nixpkgs.nixlore.dev>
References: <205122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205122/commits/6469465c6bf4bbc9eda779daa100ffa773f82d8d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to do
lib.getExe pkgs.rstudioServerWrapper
but this would not get the correct binary because the wrapping erases
rstudio meta.mainProgram 's entry.

Also the wrapper-rstudio wouldn't copy the rstudio-server executable.
This change fixes that.
---
 pkgs/development/r-modules/wrapper-rstudio.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
index b20b61d6c58d..b805abec58b6 100644
--- a/pkgs/development/r-modules/wrapper-rstudio.nix
+++ b/pkgs/development/r-modules/wrapper-rstudio.nix
@@ -9,7 +9,8 @@
 , fontconfig
 }:
 
-runCommand (rstudio.name + "-wrapper")
+let
+  drv = runCommand (rstudio.name + "-wrapper")
 {
   preferLocalBuild = true;
   allowSubstitutes = false;
@@ -44,6 +45,9 @@ runCommand (rstudio.name + "-wrapper")
       makeWrapper ${rstudio}/bin/rsession $out/bin/rsession \
         --set R_PROFILE_USER $out/$fixLibsR --set FONTCONFIG_FILE ${fontconfig.out}/etc/fonts/fonts.conf
 
+      makeWrapper ${rstudio}/bin/rstudio-server $out/bin/rstudio-server \
+        --set R_PROFILE_USER $out/$fixLibsR --set FONTCONFIG_FILE ${fontconfig.out}/etc/fonts/fonts.conf
+
       makeWrapper ${rstudio}/bin/rserver $out/bin/rserver \
         --add-flags --rsession-path=$out/bin/rsession
     ''
@@ -52,4 +56,6 @@ runCommand (rstudio.name + "-wrapper")
         makeQtWrapper ${rstudio}/bin/rstudio $out/bin/rstudio \
           --set R_PROFILE_USER $out/$fixLibsR
       '')
-  )
+  );
+  in
+    drv // { inherit (rstudio) meta; }
