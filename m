From: "Dusk Banks" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] buildenv: pass preferLocalBuild & allowSubstitutes
Date: Sun, 25 Apr 2021 05:11:32 +0000
Message-ID: <120578.patch.c588d0eae13d@nixpkgs.nixlore.dev>
In-Reply-To: <120578@nixpkgs.nixlore.dev>
References: <120578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120578/commits/c588d0eae13d346a212fa4d562408aabd162329d
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids an `.overrideAttrs` invocation in `buildTexliveCombinedEnv`.
---
 pkgs/build-support/buildenv/default.nix        | 8 +++++---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 6 ++++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index c2186cf6bfa0..c4c081c586a6 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -40,6 +40,9 @@ lib.makeOverridable
 , nativeBuildInputs ? [] # Handy e.g. if using makeWrapper in `postBuild`.
 , buildInputs ? []
 
+, preferLocalBuild ? true
+, allowSubstitutes ? false
+
 , passthru ? {}
 , meta ? {}
 }:
@@ -55,7 +58,8 @@ runCommand name
   rec {
     inherit manifest ignoreCollisions checkCollisionContents passthru
             meta pathsToLink extraPrefix postBuild
-            nativeBuildInputs buildInputs;
+            nativeBuildInputs buildInputs
+            preferLocalBuild allowSubstitutes;
     pkgs = builtins.toJSON (map (drv: {
       paths =
         # First add the usual output(s): respect if user has chosen explicitly,
@@ -71,8 +75,6 @@ runCommand name
           (builtins.map (outName: drv.${outName} or null) extraOutputsToInstall);
       priority = drv.meta.priority or 5;
     }) paths);
-    preferLocalBuild = true;
-    allowSubstitutes = false;
     # XXX: The size is somewhat arbitrary
     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
   }
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 3b13c6d1fd84..9d3950131391 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -41,7 +41,7 @@ let
   mkUniqueOutPaths = pkgs: uniqueStrings
     (map (p: p.outPath) (builtins.filter lib.isDerivation pkgs));
 
-in (buildEnv {
+in buildEnv {
   name = "texlive-${extraName}-${texliveBin.texliveYear}${extraVersion}";
 
   extraPrefix = "/share/texmf";
@@ -53,6 +53,8 @@ in (buildEnv {
     "/tex/generic/config" # make it a real directory for scheme-infraonly
   ];
 
+  allowSubstitutes = true;
+
   buildInputs = [ makeWrapper ] ++ pkgList.extraInputs;
 
   # This is set primarily to help find-tarballs.nix to do its job
@@ -279,6 +281,6 @@ in (buildEnv {
   ''
     + texliveBin.cleanBrokenLinks
   ;
-}).overrideAttrs (_: { allowSubstitutes = true; })
+}
 # TODO: make TeX fonts visible by fontconfig: it should be enough to install an appropriate file
 #       similarly, deal with xe(la)tex font visibility?
