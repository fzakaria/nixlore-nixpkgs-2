From: "halfdrie" <146439939+halfdrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] another attempt (will be squashed)
Date: Fri, 29 Sep 2023 12:41:26 +0000
Message-ID: <258030.patch.d65c44534598@nixpkgs.nixlore.dev>
In-Reply-To: <258030@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030/commits/d65c4453459812d1f4e5fc9dcb90db76c7f1c5c7
X-GitHub-Login: halfdrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/stash/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
index f763b0e2c2cf..007eb74171fd 100644
--- a/pkgs/servers/stash/default.nix
+++ b/pkgs/servers/stash/default.nix
@@ -30,9 +30,7 @@ let
   ui = mkYarnPackage {
     inherit version;
     pname = "${pname}-ui";
-
     src = uiSrc;
-    packageJSON = "${uiSrc}/package.json";
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${uiSrc}/yarn.lock";
@@ -57,14 +55,15 @@ let
 
       yarn --offline run gqlgen
       yarn --offline build
+      mv build $out
     '';
 
-    installPhase = "mv build $out";
-
     distPhase = "true";
+    dontInstall = true;
+    dontFixup = true;
   };
 in
-buildGoModule rec {
+buildGoModule {
   inherit pname version src;
 
   vendorHash = null;
@@ -86,7 +85,7 @@ buildGoModule rec {
   nativeBuildInputs = [ makeWrapper ];
 
   preBuild = ''
-    cp -R ${ui} ui/v2.5/build
+    cp -a ${ui} ui/v2.5/build
 
     # `go mod tidy` requires internet access and does nothing
     echo "skip_mod_tidy: true" >> gqlgen.yml
