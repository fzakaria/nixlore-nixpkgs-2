From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androidenv.buildGradleApp: changes
Date: Fri, 08 Sep 2023 19:39:44 +0000
Message-ID: <254082.patch.cb59cd93845f@nixpkgs.nixlore.dev>
In-Reply-To: <254082@nixpkgs.nixlore.dev>
References: <254082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254082/commits/cb59cd93845fd85a11925bfee40cc2f825b6900b
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/androidenv/build-gradle-app.nix            | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/build-gradle-app.nix b/pkgs/development/mobile/androidenv/build-gradle-app.nix
index f6f02ff5cc44..ec90927441f3 100644
--- a/pkgs/development/mobile/androidenv/build-gradle-app.nix
+++ b/pkgs/development/mobile/androidenv/build-gradle-app.nix
@@ -6,14 +6,13 @@ args@{ name, src, platformVersions ? [ "8" ]
      , useGoogleAPIs ? false, useGooglePlayServices ? false
      , release ? false, keyStore ? null, keyAlias ? null
      , keyStorePassword ? null, keyAliasPassword ? null
-     , useNDK ? false, buildInputs ? [], mavenDeps, gradleTask
-     , buildDirectory ? "./.", acceptAndroidSdkLicenses ? false }:
+     , useNDK ? false, nativeBuildInputs ? [], mavenDeps ? null, gradleTask
+     , buildDirectory ? "./." }:
 
 assert release -> keyStore != null;
 assert release -> keyAlias != null;
 assert release -> keyStorePassword != null;
 assert release -> keyAliasPassword != null;
-assert acceptAndroidSdkLicenses;
 
 let
   inherit (lib) optionalString optional;
@@ -60,11 +59,11 @@ stdenv.mkDerivation ({
   ANDROID_HOME = "${androidsdkComposition.androidsdk}/libexec";
   ANDROID_NDK_HOME = "${androidsdkComposition.ndk-bundle}/libexec/android-sdk/ndk-bundle";
 
-  buildInputs = [ jdk gradle ] ++ buildInputs ++ lib.optional useNDK [ androidsdkComposition.ndk-bundle gnumake gawk file which ];
+  nativeBuildInputs = [ jdk gradle ] ++ nativeBuildInputs ++ lib.optional useNDK [ androidsdkComposition.ndk-bundle gnumake gawk file which ];
 
-  DEPENDENCIES = buildEnv { name = "${name}-maven-deps";
+  DEPENDENCIES = if mavenDeps != null then buildEnv { name = "${name}-maven-deps";
                             paths = map m2install mavenDeps;
-                          };
+                          } else null;
 
   buildPhase = ''
     ${optionalString release ''
