From: "fedeinthemix" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] julia: apply suggestions from code review
Date: Sat, 14 Jan 2023 11:30:42 +0000
Message-ID: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
In-Reply-To: <210685@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685/commits/331a96c699c423c73d8844e356a940b129f867d4
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 doc/languages-frameworks/julia.section.md       | 11 ++++++-----
 pkgs/development/compilers/julia/build-env.nix  |  8 ++++----
 .../compilers/julia/build-julia-package.nix     | 17 +++++------------
 .../compilers/julia/with-packages.nix           |  9 ++++-----
 pkgs/development/julia-modules/README.md        |  5 +++--
 pkgs/development/julia-modules/julia2nix.nix    |  5 ++---
 pkgs/top-level/all-packages.nix                 |  2 +-
 pkgs/top-level/julia-packages.nix               |  7 ++-----
 8 files changed, 27 insertions(+), 37 deletions(-)

diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
index 0c4aa7b64ced..621fb0386304 100644
--- a/doc/languages-frameworks/julia.section.md
+++ b/doc/languages-frameworks/julia.section.md
@@ -2,13 +2,14 @@
 
 ### Installing Julia Packages {#sssec-installing-julia-packages}
 
-Most Julia compilers available in Nixpkgs have a passthru attribute
-called `withPackages`. This function permits creating a collection of
+Julia compilers available in Nixpkgs have a passthru attribute called
+`withPackages`. This function permits creating a collection of
 packages ready for use in Julia as in many other language frameworks.
-For example, to make the package `Plots` available to Julia you can run
+For example, to make the package `Plots` available to Julia you can
+use the following attr
 
-```ShellSession
-$ nix-shell -p 'julia-bin.withPackages (p: with p; [ Plots ])'
+```nix
+julia-bin.withPackages (ps: with ps; [ Plots ])
 ```
 
 The list of Julia packages in Nixpkgs is accessible through the
diff --git a/pkgs/development/compilers/julia/build-env.nix b/pkgs/development/compilers/julia/build-env.nix
index be66d68f3cf9..f2b2d8081a55 100644
--- a/pkgs/development/compilers/julia/build-env.nix
+++ b/pkgs/development/compilers/julia/build-env.nix
@@ -13,10 +13,10 @@ buildEnv {
   pathsToLink = [ "/share/julia" ];
 
   postBuild = ''
-      makeWrapper ${julia}/bin/julia $out/bin/julia \
-        --set JULIA_LOAD_PATH "$JULIA_LOAD_PATH:$out/share/julia/packages" \
-        --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia"
-    '';
+    makeWrapper ${julia}/bin/julia $out/bin/julia \
+      --set JULIA_LOAD_PATH "$JULIA_LOAD_PATH:$out/share/julia/packages" \
+      --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia"
+  '';
 
   passthru = { inherit julia; };
 }
diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
index a631cc732415..7e8fb7349a2b 100644
--- a/pkgs/development/compilers/julia/build-julia-package.nix
+++ b/pkgs/development/compilers/julia/build-julia-package.nix
@@ -11,13 +11,7 @@
 }:
 
 # Build an individual package
-{ fullPkgName ? "${attrs.pname}-${attrs.version}"
-
-, src
-
-, dontPatch ? false
-, patches ? []
-, patchPhase ? ""
+{ src
 
 , enableParallelBuilding ? true
 # Build-time dependencies for the package, which were compiled for the system compiling this.
@@ -39,7 +33,6 @@
 # requiredJuliaPackages are ALSO installed into Julia.
 , requiredJuliaPackages ? []
 
-, preBuild ? ""
 , meta ? {}
 , passthru ? {}
 
@@ -70,10 +63,10 @@ let
   ];
 
 in stdenv.mkDerivation ({
-  packageName = "${fullPkgName}";
   # The name of the package ends up being
   # "julia-version-package-version"
-  name = "${julia.pname}-${julia.version}-${fullPkgName}";
+  name = "${julia.pname}-${julia.version}-${attrs.pname}-${attrs.version}";
+  inherit (attrs) pname version;
 
   # This states that any package built with the function that this returns
   # will be a julia package. This is used for ensuring other julia
@@ -151,13 +144,13 @@ in stdenv.mkDerivation ({
   dontInstall = true;
 
   # Patch interpreter of bundled binary files
-  postFixup = if isJuliaArtifact  then ''
+  postFixup = lib.optionalString isJuliaArtifact ''
     if [[ -d "$out"/share/julia/artifacts/${attrs.juliaPath}/bin ]]; then
       for fn in $out/share/julia/artifacts/${attrs.juliaPath}/bin/*; do
           isELF $fn && patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} $fn || true
       done;
     fi
-  '' else "";
+  '';
 
   inherit meta;
 } // attrs')
diff --git a/pkgs/development/compilers/julia/with-packages.nix b/pkgs/development/compilers/julia/with-packages.nix
index a015646b9777..336ba9d0639c 100644
--- a/pkgs/development/compilers/julia/with-packages.nix
+++ b/pkgs/development/compilers/julia/with-packages.nix
@@ -38,17 +38,16 @@ let juliaPackages = lib.recurseIntoAttrs
       # '*' means that if X11 is not available, it will try other
       # backends.
       profile = ''
-          export FONTCONFIG_FILE=/etc/fonts/fonts.conf
-          export GDK_BACKEND="x11,*"
-          '';
+        export FONTCONFIG_FILE=/etc/fonts/fonts.conf
+        export GDK_BACKEND="x11,*"
+      '';
 
       runScript = "${julia}/bin/julia";
 
       passthru = {
         inherit juliaPackages withPackages;
         julia-unwrapped = julia;
-        version = julia.version;
-        meta = julia.meta;
+        inherit (julia) meta version;
       };
 
     };
diff --git a/pkgs/development/julia-modules/README.md b/pkgs/development/julia-modules/README.md
index bfae815e7b6e..7468c27efcc9 100644
--- a/pkgs/development/julia-modules/README.md
+++ b/pkgs/development/julia-modules/README.md
@@ -1,2 +1,3 @@
-The definitions in `default.nix` are generated with `julia2nix`. Use
-it to update the list.
+The definitions in `default.nix` are generated with the `julia2nix`
+program defined in this directory, and available as an attribute of
+the same name in nixpkgs. Use it to update the list.
diff --git a/pkgs/development/julia-modules/julia2nix.nix b/pkgs/development/julia-modules/julia2nix.nix
index 44fccfb8dba9..a4003f4a1141 100644
--- a/pkgs/development/julia-modules/julia2nix.nix
+++ b/pkgs/development/julia-modules/julia2nix.nix
@@ -2,7 +2,6 @@
 , julia
 }:
 
-writeScriptBin "julia2nix"
-  ''
+writeScriptBin "julia2nix" ''
   ${julia.withPackages (ps: with ps; [ ArgParse ])}/bin/julia -- ${./julia2nix.jl} "$@"
-  ''
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44cd8f5c33f7..3507f3cade9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15517,7 +15517,7 @@ with pkgs;
   wrapJulia = callPackage ../development/compilers/julia/wrap.nix { };
   julia_16-bin =  wrapJulia (callPackage ../development/compilers/julia/1.6-bin.nix { });
   julia_18-bin = wrapJulia (callPackage ../development/compilers/julia/1.8-bin.nix { });
-  julia_19-bin = wrapJulia callPackage ../development/compilers/julia/1.9-bin.nix { };
+  julia_19-bin = wrapJulia (callPackage ../development/compilers/julia/1.9-bin.nix { });
 
   julia_18 = wrapJulia (callPackage ../development/compilers/julia/1.8.nix { });
   julia_19 = wrapJulia (callPackage ../development/compilers/julia/1.9.nix { });
diff --git a/pkgs/top-level/julia-packages.nix b/pkgs/top-level/julia-packages.nix
index 6d804dc8eb12..09f4154c16ac 100644
--- a/pkgs/top-level/julia-packages.nix
+++ b/pkgs/top-level/julia-packages.nix
@@ -5,14 +5,11 @@
 , julia
 }:
 
-with lib;
-
-makeScope newScope (self:
+lib.makeScope newScope (self:
   let
     callPackage = self.callPackage;
 
     buildJuliaPackage = callPackage ../development/compilers/julia/build-julia-package.nix {
-      inherit lib stdenv;
       inherit julia;
       inherit computeRequiredJuliaPackages computeJuliaDepotPath computeJuliaLoadPath computeJuliaArtifacts;
     };
@@ -36,7 +33,7 @@ makeScope newScope (self:
     # The content of '../development/julia-modules/default.nix' is generated
     # with 'julia2nix'.
     juliaPkgsList = callPackage ../development/julia-modules {
-      inherit juliaPkgs pkgs lib;
+      inherit juliaPkgs;
       inherit computeRequiredJuliaPackages computeJuliaDepotPath computeJuliaLoadPath computeJuliaArtifacts;
     };
 
