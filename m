From: "ppom" <ppom@ppom.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allow flutter.buildFlutterApplication attrs to be overriden
Date: Tue, 12 Sep 2023 22:33:53 +0000
Message-ID: <254831.patch.8ede885fbef8@nixpkgs.nixlore.dev>
In-Reply-To: <254831@nixpkgs.nixlore.dev>
References: <254831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254831/commits/8ede885fbef8d12b03af4ec803bf0e60606cb973
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index c109804680f3..6fab3a675bdd 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -58,7 +58,7 @@ let
     buildDrvArgs = args;
   };
 
-  baseDerivation = llvmPackages_13.stdenv.mkDerivation (finalAttrs: args // {
+  baseDerivation = llvmPackages_13.stdenv.mkDerivation (finalAttrs: {
     inherit flutterBuildFlags runtimeDependencies;
 
     outputs = [ "out" "debug" ];
@@ -153,7 +153,7 @@ let
     passthru = (args.passthru or {}) // {
       inherit (deps) depsListFile;
     };
-  });
+  } // args);
 
   packageOverrideRepository = (callPackage ../../development/compilers/flutter/package-overrides { }) // customPackageOverrides;
   productPackages = builtins.filter (package: package.kind != "dev")
