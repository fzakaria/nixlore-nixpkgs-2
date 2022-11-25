From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zinc: address review comments
Date: Fri, 25 Nov 2022 02:23:51 +0000
Message-ID: <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
In-Reply-To: <202764@nixpkgs.nixlore.dev>
References: <202764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202764/commits/18fc6612f571f979cc7d348a6b014cb283534ed3
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/zinc.nix | 17 ++++++-----------
 pkgs/servers/search/zinc/default.nix   | 14 +++++++-------
 2 files changed, 13 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/search/zinc.nix b/nixos/modules/services/search/zinc.nix
index 4921f5b615a3..5f4bf7ebbe6c 100644
--- a/nixos/modules/services/search/zinc.nix
+++ b/nixos/modules/services/search/zinc.nix
@@ -6,14 +6,8 @@ let
   cfg = config.services.zinc;
 in
 {
-  ###### interface
-
   options.services.zinc = {
-    enable = mkOption {
-      type = types.bool;
-      description = lib.mdDoc "Whether to enable ZincSearch.";
-      default = false;
-    };
+    enable = mkEnableOption (lib.mdDoc "Whether to enable ZincSearch.");
 
     package = mkOption {
       type = types.package;
@@ -46,8 +40,6 @@ in
     };
   };
 
-  ###### implementation
-
   config = mkIf cfg.enable {
     systemd.services.zinc = {
       description = "ZincSearch Daemon";
@@ -57,14 +49,17 @@ in
         ZINC_FIRST_ADMIN_USER = cfg.firstAdminUsername;
         ZINC_SERVER_PORT = toString cfg.port;
         ZINC_PROMETHEUS_ENABLE = "true";
-        GIN_MODE = "release"; # https://github.com/zinclabs/zinc/blob/16ccff60aa361421e0075e44e47142986cedebe1/pkg/config/config.go#L121
+
+        # recommended setting for production operation of the Gin web framework
+        # https://github.com/zinclabs/zinc/blob/16ccff60aa361421e0075e44e47142986cedebe1/pkg/config/config.go#L121
+        GIN_MODE = "release";
       };
 
       script = ''
         export ZINC_DATA_PATH=$STATE_DIRECTORY
         export ZINC_FIRST_ADMIN_PASSWORD="$(head -n1 ${escapeShellArg cfg.firstAdminPasswordFile})"
         if [[ $ZINC_FIRST_ADMIN_PASSWORD == "" ]]; then
-          echo "ZINC_FIRST_ADMIN_PASSWORD is unset"
+          echo "ZINC_FIRST_ADMIN_PASSWORD is unset; check that the NixOS firstAdminPasswordFile option is not blank or empty"
           exit 1
         fi
         ${cfg.package}/bin/zinc
diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
index 4a55830c9edd..3d10936d00ae 100644
--- a/pkgs/servers/search/zinc/default.nix
+++ b/pkgs/servers/search/zinc/default.nix
@@ -1,7 +1,7 @@
-{ lib, stdenv, fetchFromGitHub, pkgs, buildGoModule }:
+{ lib, stdenv, fetchFromGitHub, buildGoModule, callPackage, nodejs-18_x }:
 
 let
-  nodeDependencies = (pkgs.callPackage ./web/default.nix {}).nodeDependencies.override (old: {
+  nodeDependencies = (callPackage ./web {}).nodeDependencies.override (old: {
     CYPRESS_INSTALL_BINARY = "0";
   });
 in
@@ -24,7 +24,7 @@ buildGoModule rec {
   web = stdenv.mkDerivation {
     pname = "${pname}-web";
     inherit src version;
-    buildInputs = [pkgs.nodejs-18_x];
+    buildInputs = [ nodejs-18_x ];
     buildPhase = ''
       cd web
       export PATH="${nodeDependencies}/bin:$PATH"
@@ -38,14 +38,14 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-akjb0cxHbITKS26c+7lVSHWO/KRoQVVKzAOra+tdAD8=";
   preBuild = ''
-    # (can't symlink; "can't embed irregular file")
+    # goembed does not support symlinks
     cp -rf ${web} web/dist
   '';
   buildPhase = ''
     runHook preBuild
     go build \
       -o zinc \
-      -ldflags="-s -w -X github.com/zinclabs/zinc/pkg/meta.Version=${version} -X github.com/zinclabs/zinc/pkg/meta.CommitHash=${src.rev} -X github.com/zinclabs/zinc/pkg/meta.BuildDate=19691231" \
+      -ldflags="-s -w -X github.com/zinclabs/zinc/pkg/meta.Version=${version} -X github.com/zinclabs/zinc/pkg/meta.CommitHash=${src.rev} -X github.com/zinclabs/zinc/pkg/meta.BuildDate=19700101" \
       cmd/zinc/main.go
     runHook postInstall
   '';
@@ -61,8 +61,8 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
-    inherit (src.meta) homepage;
-    description = "ZincSearch - A lightweight alternative to elasticsearch that requires minimal resources";
+    homepage = "https://zincsearch.com/";
+    description = "Lightweight alternative to elasticsearch that requires minimal resources";
     license = licenses.asl20;
     maintainers = with maintainers; [ mfenniak ];
     platforms = platforms.linux;
