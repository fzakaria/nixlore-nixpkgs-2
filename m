From: "halfdrie" <146439939+halfdrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add fixes (will be squashed with previous commit)
Date: Fri, 29 Sep 2023 12:41:25 +0000
Message-ID: <258030.patch.235d94641311@nixpkgs.nixlore.dev>
In-Reply-To: <258030@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030/commits/235d946413116c792f12304ac94e08be8d7d4bcf
X-GitHub-Login: halfdrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/stash/default.nix | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
index 1e2458e71120..f763b0e2c2cf 100644
--- a/pkgs/servers/stash/default.nix
+++ b/pkgs/servers/stash/default.nix
@@ -11,6 +11,7 @@
 }:
 
 let
+  pname = "stash";
   version = "0.22.1";
 
   # these hashes can be updated by update.sh
@@ -18,25 +19,29 @@ let
   srcHash = "sha256-QtAZ9+ujqHm4lMGOf4tiBYio/LKAeBc6WPkfDH2mKOE=";
   yarnHash = "sha256-qP/9EK7rZQ7Wn0WQmrWcJhiD73S5I6TnSfYE0fJqFsI=";
 
-  baseSrc = fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "stashapp";
-    repo = "stash";
+    repo = pname;
     rev = "v${version}";
     hash = srcHash;
   };
+  uiSrc = "${src}/ui/v2.5";
 
-  ui = mkYarnPackage rec {
+  ui = mkYarnPackage {
     inherit version;
-    pname = "stash-ui";
-    src = "${baseSrc}/ui/v2.5";
+    pname = "${pname}-ui";
+
+    src = uiSrc;
+    packageJSON = "${uiSrc}/package.json";
 
     offlineCache = fetchYarnDeps {
-      yarnLock = "${src}/yarn.lock";
+      yarnLock = "${uiSrc}/yarn.lock";
       hash = yarnHash;
     };
 
     postPatch = ''
-      substituteInPlace codegen.yml --replace "../../graphql/" "${baseSrc}/graphql/"
+      substituteInPlace codegen.yml \
+        --replace "../../graphql/" "${src}/graphql/"
     '';
 
     configurePhase = ''
@@ -60,9 +65,7 @@ let
   };
 in
 buildGoModule rec {
-  inherit version;
-  pname = "stash";
-  src = baseSrc;
+  inherit pname version src;
 
   vendorHash = null;
 
@@ -76,7 +79,7 @@ buildGoModule rec {
   ];
   tags = [ "sqlite_stat4" ];
 
-  subPackages = [ "cmd/phasher" "cmd/stash" ];
+  subPackages = [ "cmd/stash" ];
 
   buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Cocoa WebKit ]);
 
@@ -93,9 +96,7 @@ buildGoModule rec {
   '';
 
   postFixup = ''
-    for bin in $out/bin/phasher $out/bin/stash; do
-      wrapProgram $bin --prefix PATH : "${lib.makeBinPath [ ffmpeg-full vips ]}"
-    done
+    wrapProgram $out/bin/stash --prefix PATH : "${lib.makeBinPath [ ffmpeg-full vips ]}"
   '';
 
   passthru.updateScript = ./update.sh;
