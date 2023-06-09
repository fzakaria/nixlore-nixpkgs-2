From: "Uri Baghin" <uri@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-unwrapped: add darwin
Date: Fri, 09 Jun 2023 22:33:09 +0000
Message-ID: <236936.patch.5035e90ffa0d@nixpkgs.nixlore.dev>
In-Reply-To: <236936@nixpkgs.nixlore.dev>
References: <236936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236936/commits/5035e90ffa0d27b1bbed78709f2cf72062c4b89f
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/librewolf/default.nix | 68 ++++++++++++++-----
 .../browsers/librewolf/librewolf.nix          |  2 +-
 .../networking/browsers/librewolf/src.json    | 12 ++++
 .../networking/browsers/librewolf/src.nix     |  2 +-
 .../networking/browsers/librewolf/update.nix  | 14 +++-
 5 files changed, 77 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
index 4dde2d57d7e0..f89888803adb 100644
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ b/pkgs/applications/networking/browsers/librewolf/default.nix
@@ -1,34 +1,66 @@
-{ stdenv, lib, callPackage, buildMozillaMach, nixosTests }:
+{ stdenv
+  , lib
+  , callPackage
+  , buildMozillaMach
+  , fetchurl
+  , nixosTests
+  , undmg
+}:
 
 let
   librewolf-src = callPackage ./librewolf.nix { };
-in
-((buildMozillaMach rec {
   pname = "librewolf";
-  applicationName = "LibreWolf";
-  binaryName = "librewolf";
-  version = librewolf-src.packageVersion;
-  src = librewolf-src.firefox;
-  inherit (librewolf-src) extraConfigureFlags extraPatches extraPostPatch extraPassthru;
-
   meta = {
     description = "A fork of Firefox, focused on privacy, security and freedom";
     homepage = "https://librewolf.net/";
     maintainers = with lib.maintainers; [ squalus ];
     platforms = lib.platforms.unix;
-    badPlatforms = lib.platforms.darwin;
     broken = stdenv.buildPlatform.is32bit; # since Firefox 60, build on 32-bit platforms fails with "out of memory".
-                                           # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
+                                          # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
     maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
     license = lib.licenses.mpl20;
   };
-  tests = [ nixosTests.librewolf ];
   updateScript = callPackage ./update.nix {
     attrPath = "librewolf-unwrapped";
   };
-}).override {
-  crashreporterSupport = false;
-  enableOfficialBranding = false;
-}).overrideAttrs (prev: {
-  MOZ_REQUIRE_SIGNING = "";
-})
+in
+if
+  stdenv.isDarwin
+then
+  stdenv.mkDerivation {
+    inherit pname;
+    version = librewolf-src.packageVersion;
+    src =
+      let
+        bin = with librewolf-src.bin.mac; if stdenv.isAarch64 then aarch64 else x86_64;
+      in
+        fetchurl { inherit (bin) url sha256; };
+    nativeBuildInputs = [ undmg ];
+    sourceRoot = ".";
+    installPhase = ''
+      mkdir -p $out/Applications
+      cp -r *.app $out/Applications
+    '';
+    inherit meta;
+    passthru = {
+      inherit updateScript;
+    };
+  }
+else
+  ((buildMozillaMach rec {
+    inherit pname;
+    applicationName = "LibreWolf";
+    binaryName = "librewolf";
+    version = librewolf-src.packageVersion;
+    src = librewolf-src.firefox;
+    inherit (librewolf-src) extraConfigureFlags extraPatches extraPostPatch extraPassthru;
+
+    inherit meta;
+    tests = [ nixosTests.librewolf ];
+    inherit updateScript;
+  }).override {
+    crashreporterSupport = false;
+    enableOfficialBranding = false;
+  }).overrideAttrs (prev: {
+    MOZ_REQUIRE_SIGNING = "";
+  })
diff --git a/pkgs/applications/networking/browsers/librewolf/librewolf.nix b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
index baa76488f661..16c8fae26a64 100644
--- a/pkgs/applications/networking/browsers/librewolf/librewolf.nix
+++ b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
@@ -4,7 +4,7 @@ let
 in
 rec {
 
-  inherit (src) packageVersion firefox source;
+  inherit (src) packageVersion firefox source bin;
 
   extraPatches = [ ];
 
diff --git a/pkgs/applications/networking/browsers/librewolf/src.json b/pkgs/applications/networking/browsers/librewolf/src.json
index f3d52071fe4f..9ae3ffe7b48b 100644
--- a/pkgs/applications/networking/browsers/librewolf/src.json
+++ b/pkgs/applications/networking/browsers/librewolf/src.json
@@ -7,5 +7,17 @@
   "firefox": {
     "version": "113.0.2",
     "sha512": "7b1ff7d547fda02901f54a2593e03598a830698192003d833e27b85db0e00571ff66e03ebd4089e76fa65b09df000cbb2542450beeabb0b310875910603e6743"
+  },
+  "bin": {
+    "mac": {
+      "x86_64": {
+        "url": "https://gitlab.com/librewolf-community/browser/macos/uploads/62a3836df78e94c13455d85abaf521c1/librewolf-113.0.2-1.en-US.mac.x86_64.dmg",
+        "sha256": "0sncfvxfmrs7ikv03m8xgd0ha58q8j508pf68x2yqkqnyr8anl0w"
+      },
+      "aarch64": {
+        "url": "https://gitlab.com/librewolf-community/browser/macos/uploads/ee6be51c4b9eee802cd7df889bfcf622/librewolf-113.0.2-1.en-US.mac.aarch64.dmg",
+        "sha256": "1p255g72cjssfsrbnbgfvakdz46p1gi0rpjah7w19b1kvgskx5j2"
+      }
+    }
   }
 }
diff --git a/pkgs/applications/networking/browsers/librewolf/src.nix b/pkgs/applications/networking/browsers/librewolf/src.nix
index a2100ac2ab8b..4cdaaa09702f 100644
--- a/pkgs/applications/networking/browsers/librewolf/src.nix
+++ b/pkgs/applications/networking/browsers/librewolf/src.nix
@@ -2,7 +2,7 @@
 let src = lib.importJSON ./src.json;
 in
 {
-  inherit (src) packageVersion;
+  inherit (src) packageVersion bin;
   source = fetchFromGitLab {
     owner = "librewolf-community";
     repo = "browser/source";
diff --git a/pkgs/applications/networking/browsers/librewolf/update.nix b/pkgs/applications/networking/browsers/librewolf/update.nix
index b8bc64afafe0..023a31de2b63 100644
--- a/pkgs/applications/networking/browsers/librewolf/update.nix
+++ b/pkgs/applications/networking/browsers/librewolf/update.nix
@@ -6,6 +6,7 @@
 , curl
 , gnupg
 , jq
+, nix
 , nix-prefetch-git
 , moreutils
 , runtimeShell
@@ -14,7 +15,7 @@
 
 writeScript "update-librewolf" ''
   #!${runtimeShell}
-  PATH=${lib.makeBinPath [ coreutils curl gnugrep gnupg gnused jq moreutils nix-prefetch-git ]}
+  PATH=${lib.makeBinPath [ coreutils curl gnugrep gnupg gnused jq moreutils nix nix-prefetch-git  ]}
   set -euo pipefail
 
   latestTag=$(curl https://gitlab.com/api/v4/projects/librewolf-community%2Fbrowser%2Fsource/repository/tags?per_page=1 | jq -r .[0].name)
@@ -44,6 +45,13 @@ writeScript "update-librewolf" ''
     exit 1
   fi
 
+  macosAssets=$(curl https://gitlab.com/api/v4/projects/librewolf-community%2Fbrowser%2Fmacos/releases/v$latestTag/assets/links)
+  x86_64url=$(jq --raw-output --arg name librewolf-$latestTag.en-US.mac.x86_64.dmg '.[] | select(.name==$name) | .url' <<< "$macosAssets")
+  x86_64hash=$(nix-prefetch-url --type sha256 $x86_64url)
+  aarch64url=$(jq --raw-output --arg name librewolf-$latestTag.en-US.mac.aarch64.dmg '.[] | select(.name==$name) | .url' <<< "$macosAssets")
+  aarch64hash=$(nix-prefetch-url --type sha256 $aarch64url)
+
+
   HOME=$(mktemp -d)
   export GNUPGHOME=$(mktemp -d)
   gpg --receive-keys 14F26682D0916CDD81E37B6D61B7B526D98F0353
@@ -59,6 +67,10 @@ writeScript "update-librewolf" ''
 
   jq ".source.rev = \"$latestTag\"" $srcJson | sponge $srcJson
   jq ".source.sha256 = \"$srcHash\"" $srcJson | sponge $srcJson
+  jq ".bin.mac.x86_64.url = \"$x86_64url\"" $srcJson | sponge $srcJson
+  jq ".bin.mac.x86_64.sha256 = \"$x86_64hash\"" $srcJson | sponge $srcJson
+  jq ".bin.mac.aarch64.url = \"$aarch64url\"" $srcJson | sponge $srcJson
+  jq ".bin.mac.aarch64.sha256 = \"$aarch64hash\"" $srcJson | sponge $srcJson
   jq ".firefox.version = \"$ffVersion\"" $srcJson | sponge $srcJson
   jq ".firefox.sha512 = \"$ffHash\"" $srcJson | sponge $srcJson
   jq ".packageVersion = \"$lwVersion\"" $srcJson | sponge $srcJson
