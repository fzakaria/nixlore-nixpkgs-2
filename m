From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pomerium: consolidate ui and base package
Date: Sun, 21 Aug 2022 18:07:26 +0000
Message-ID: <187775.patch.0b16c98205c0@nixpkgs.nixlore.dev>
In-Reply-To: <187775@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775/commits/0b16c98205c02df91ab72d687a66927f34e3a7aa
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/pomerium/common.nix  | 25 -------------
 pkgs/servers/http/pomerium/default.nix | 50 +++++++++++++++++++++++---
 pkgs/servers/http/pomerium/ui.nix      | 38 --------------------
 pkgs/top-level/all-packages.nix        |  4 +--
 4 files changed, 47 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/servers/http/pomerium/common.nix
 delete mode 100644 pkgs/servers/http/pomerium/ui.nix

diff --git a/pkgs/servers/http/pomerium/common.nix b/pkgs/servers/http/pomerium/common.nix
deleted file mode 100644
index 24071eb5044d..000000000000
--- a/pkgs/servers/http/pomerium/common.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ fetchFromGitHub
-, lib
-}:
-
-{
-  version = "0.19.0";
-  srcSha256 = "sha256:0s5ji1iywymzxlv89y3ivl5vngkifhbpidpwxdrh969l3c5r4klf";
-  vendorSha256 = "sha256:1p78nb7bryvs7p5iq6ihylflyjia60x4hd9c62ffwz37dwqlbi33";
-  yarnSha256 = "sha256:1n6swanrds9hbd4yyfjzpnfhsb8fzj1pwvvcg3w7b1cgnihclrmv";
-
-  src = fetchFromGitHub {
-    owner = "pomerium";
-    repo = "pomerium";
-    rev = "v${version}";
-    sha256 = srcSha256;
-  };
-
-  meta = with lib; {
-    homepage = "https://pomerium.io";
-    description = "Authenticating reverse proxy";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lukegb ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
-  };
-}
diff --git a/pkgs/servers/http/pomerium/default.nix b/pkgs/servers/http/pomerium/default.nix
index 31f9a7e59e0c..42af2054caf2 100644
--- a/pkgs/servers/http/pomerium/default.nix
+++ b/pkgs/servers/http/pomerium/default.nix
@@ -3,18 +3,52 @@
 , callPackage
 , lib
 , envoy
+, mkYarnPackage
+, fetchYarnDeps
 , nixosTests
-, pomerium-ui
 , pomerium-cli
 }:
 
 let
   inherit (lib) concatStringsSep concatMap id mapAttrsToList;
-  common = callPackage ./common.nix { };
 in
 buildGoModule rec {
-  inherit (common) version src vendorSha256 meta;
   pname = "pomerium";
+  version = "0.19.0";
+  src = fetchFromGitHub {
+    owner = "pomerium";
+    repo = "pomerium";
+    rev = "v${version}";
+    sha256 = "sha256:0s5ji1iywymzxlv89y3ivl5vngkifhbpidpwxdrh969l3c5r4klf";
+  };
+
+  vendorSha256 = "sha256:1p78nb7bryvs7p5iq6ihylflyjia60x4hd9c62ffwz37dwqlbi33";
+
+  ui = mkYarnPackage {
+    inherit version;
+    src = "${src}/ui";
+
+    # update pomerium-ui-package.json when updating package, sourced from ui/package.json
+    packageJSON = ./pomerium-ui-package.json;
+    offlineCache = fetchYarnDeps {
+      yarnLock = "${src}/ui/yarn.lock";
+      sha256 = "sha256:1n6swanrds9hbd4yyfjzpnfhsb8fzj1pwvvcg3w7b1cgnihclrmv";
+    };
+
+    buildPhase = ''
+      runHook preBuild
+      yarn --offline build
+      runHook postbuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -R deps/pomerium/dist $out
+      runHook postInstall
+    '';
+
+    doDist = false;
+  };
 
   subPackages = [
     "cmd/pomerium"
@@ -70,7 +104,7 @@ buildGoModule rec {
     echo '${envoy.version}' > pkg/envoy/files/envoy.version
 
     # put the built UI files where they will be picked up as part of binary build
-    cp -r ${pomerium-ui} ui
+    cp -r ${ui}/* ui/dist
   '';
 
   installPhase = ''
@@ -81,4 +115,12 @@ buildGoModule rec {
     inherit (nixosTests) pomerium;
     inherit pomerium-cli;
   };
+
+  meta = with lib; {
+    homepage = "https://pomerium.io";
+    description = "Authenticating reverse proxy";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lukegb ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+  };
 }
diff --git a/pkgs/servers/http/pomerium/ui.nix b/pkgs/servers/http/pomerium/ui.nix
deleted file mode 100644
index f2a94814ca21..000000000000
--- a/pkgs/servers/http/pomerium/ui.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, callPackage
-, fetchFromGitHub
-, fetchYarnDeps
-, mkYarnPackage }:
-let
-  common = callPackage ./common.nix { };
-in
-mkYarnPackage {
-  inherit (common) version;
-  pname = "pomerium-ui";
-  src = "${common.src}/ui";
-
-  # update pomerium-ui-package.json when updating package, sourced from ui/package.json
-  packageJSON = ./pomerium-ui-package.json;
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${common.src}/ui/yarn.lock";
-    sha256 = common.yarnSha256;
-  };
-
-  buildPhase = ''
-    runHook preBuild
-    yarn --offline build
-    runHook postbuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    cp -R deps/pomerium/dist $out
-    runHook postInstall
-  '';
-
-  doDist = false;
-
-  meta = common.meta // {
-    description = "Pomerium authenticating reverse proxy UI";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e18c5dc1e98e..6f8786a40cf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22892,9 +22892,7 @@ with pkgs;
   };
   pflogsumm = callPackage ../servers/mail/postfix/pflogsumm.nix { };
 
-  pomerium = callPackage ../servers/http/pomerium {
-    pomerium-ui = callPackage ../servers/http/pomerium/ui.nix { };
-  };
+  pomerium = callPackage ../servers/http/pomerium { };
   pomerium-cli = callPackage ../tools/security/pomerium-cli { };
 
   postgrey = callPackage ../servers/mail/postgrey { };
