From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] woodpecker-*: tweak packaging
Date: Tue, 21 Jun 2022 12:59:31 +0000
Message-ID: <178441.patch.bc7c0c919d35@nixpkgs.nixlore.dev>
In-Reply-To: <178441@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441/commits/bc7c0c919d3521a281c043f0c614fd20e604e1ad
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Use 'callPackage' to import 'common.nix'.
* Prefix the binaries with 'woodpecker-', removing the need for
  'meta.mainProgram'.
* Remove IFD in 'mkYarnPackage' by committing 'package.json'.
* Simplify the server derivation, by not building it statically.
* Expose 'woodpecker-frontend' as a package for overriding purposes.
* Reduce package size for 'woodpecker-frontend' by just keeping the 'dist'
  folder.
* Have common `ldflags` and `postBuild` values.
---
 .../woodpecker/agent.nix                      | 22 ++-----
 .../continuous-integration/woodpecker/cli.nix | 22 ++-----
 .../woodpecker/common.nix                     | 16 +++++
 .../woodpecker/frontend.nix                   | 40 ++++++++++++
 .../woodpecker/server.nix                     | 56 +++--------------
 .../woodpecker/woodpecker-package.json        | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 7 files changed, 140 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
 create mode 100644 pkgs/development/tools/continuous-integration/woodpecker/woodpecker-package.json

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/agent.nix b/pkgs/development/tools/continuous-integration/woodpecker/agent.nix
index cf2b4e6ee369..2865711d507c 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/agent.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/agent.nix
@@ -1,29 +1,17 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, callPackage, fetchFromGitHub }:
 let
-  inherit (import ./common.nix { inherit lib fetchFromGitHub; })
-    meta
-    version
-    src
-    ;
+  common = callPackage ./common.nix { };
 in
 buildGoModule {
   pname = "woodpecker-agent";
-  inherit version src;
+  inherit (common) version src ldflags postBuild;
   vendorSha256 = null;
 
   subPackages = "cmd/agent";
 
-  CGO_ENABLED = false;
+  CGO_ENABLED = 0;
 
-  ldflags = [
-    "-s"
-    "-w"
-    ''-extldflags "-static"''
-    "-X github.com/woodpecker-ci/woodpecker/version.Version=${version}"
-  ];
-
-  meta = meta // {
+  meta = common.meta // {
     description = "Woodpecker Continuous Integration agent";
-    mainProgram = "agent";
   };
 }
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
index ba9792e31cbf..b5eda9efb917 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
@@ -1,29 +1,17 @@
-{ lib, buildGoModule, fetchFromGitHub, mkYarnPackage }:
+{ lib, buildGoModule, callPackage, fetchFromGitHub }:
 let
-  inherit (import ./common.nix { inherit lib fetchFromGitHub; })
-    meta
-    version
-    src
-    ;
+  common = callPackage ./common.nix { };
 in
 buildGoModule {
   pname = "woodpecker-cli";
-  inherit version src;
+  inherit (common) version src ldflags postBuild;
   vendorSha256 = null;
 
   subPackages = "cmd/cli";
 
-  CGO_ENABLED = false;
+  CGO_ENABLED = 0;
 
-  ldflags = [
-    "-s"
-    "-w"
-    ''-extldflags "-static"''
-    "-X github.com/woodpecker-ci/woodpecker/version.Version=${version}"
-  ];
-
-  meta = meta // {
+  meta = common.meta // {
     description = "Command line client for the Woodpecker Continuous Integration server";
-    mainProgram = "cli";
   };
 }
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index ffcbe6479853..b9d63556c6ee 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -9,6 +9,22 @@ rec {
     sha256 = "sha256-HOOH3H2SXLcT2oW/xL80TO+ZSI+Haulnznpb4hlCQow=";
   };
 
+  yarnSha256 = "sha256-x9g0vSoexfknqLejgcNIigmkFnqYsmhcQNTOStcj68o=";
+
+  postBuild = ''
+    cd $GOPATH/bin
+    for f in *; do
+      mv -- "$f" "woodpecker-$f"
+    done
+    cd -
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/woodpecker-ci/woodpecker/version.Version=${version}"
+  ];
+
   meta = with lib; {
     homepage = "https://woodpecker-ci.org/";
     license = licenses.asl20;
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix b/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
new file mode 100644
index 000000000000..267fdc13985a
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
@@ -0,0 +1,40 @@
+{ lib, callPackage, fetchFromGitHub, fetchYarnDeps, mkYarnPackage }:
+let
+  common = callPackage ./common.nix { };
+in
+mkYarnPackage {
+  pname = "woodpecker-frontend";
+  inherit (common) version;
+
+  src = "${common.src}/web";
+
+  packageJSON = ./woodpecker-package.json;
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${common.src}/web/yarn.lock";
+    sha256 = common.yarnSha256;
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -R deps/woodpecker-ci/dist $out
+    echo "${common.version}" > "$out/version"
+
+    runHook postInstall
+  '';
+
+  # Do not attempt generating a tarball for woodpecker-frontend again.
+  doDist = false;
+
+  meta = common.meta // {
+    description = "Woodpecker Continuous Integration server frontend";
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/server.nix b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
index e77dbada9cfa..7e9dd4ddfe0a 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/server.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
@@ -1,59 +1,21 @@
-{ lib, buildGoModule, fetchFromGitHub, mkYarnPackage, glibc }:
+{ lib, buildGoModule, callPackage, fetchFromGitHub, woodpecker-frontend }:
 let
-  inherit (import ./common.nix { inherit lib fetchFromGitHub; })
-    meta
-    version
-    src
-    ;
-
-  frontend = mkYarnPackage {
-    pname = "woodpecker-frontend";
-    inherit version;
-
-    src = "${src}/web";
-
-    packageJSON = "${src}/web/package.json";
-    yarnLock = "${src}/web/yarn.lock";
-
-    buildPhase = ''
-      yarn build
-    '';
-
-    distPhase = "true";
-  };
+  common = callPackage ./common.nix { };
 in
 buildGoModule {
   pname = "woodpecker-server";
-  inherit version src;
+  inherit (common) version src ldflags postBuild;
   vendorSha256 = null;
 
-  subPackages = "cmd/server";
-
-  buildInputs = [
-    glibc.static
-  ];
-
-  CGO_ENABLED = true;
-
-  # FIXME: what about stdenv.hostPlatform.isMusl
-  cflags = [
-    "-I${lib.getDev glibc}/include"
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    ''-extldflags "-static"''
-    "-X github.com/woodpecker-ci/woodpecker/version.Version=${version}"
-    "-L ${lib.getLib glibc}/lib"
-  ];
-
   postPatch = ''
-    cp -r ${frontend}/libexec/woodpecker-ci/deps/woodpecker-ci/dist web/dist
+    cp -r ${woodpecker-frontend} web/dist
   '';
 
-  meta = meta // {
+  subPackages = "cmd/server";
+
+  CGO_ENABLED = 1;
+
+  meta = common.meta // {
     description = "Woodpecker Continuous Integration server";
-    mainProgram = "server";
   };
 }
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/woodpecker-package.json b/pkgs/development/tools/continuous-integration/woodpecker/woodpecker-package.json
new file mode 100644
index 000000000000..eb29431a0566
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/woodpecker/woodpecker-package.json
@@ -0,0 +1,63 @@
+{
+  "name": "woodpecker-ci",
+  "author": "Woodpecker CI",
+  "version": "0.0.0",
+  "license": "Apache-2.0",
+  "engines": {
+    "node": ">=14"
+  },
+  "scripts": {
+    "start": "vite",
+    "build": "vite build",
+    "serve": "vite preview",
+    "lint": "eslint --max-warnings 0 --ext .js,.ts,.vue,.json .",
+    "formatcheck": "prettier -c .",
+    "format:fix": "prettier --write .",
+    "typecheck": "vue-tsc --noEmit",
+    "test": "echo 'No tests configured' && exit 0"
+  },
+  "dependencies": {
+    "@kyvg/vue3-notification": "2.3.4",
+    "@meforma/vue-toaster": "1.2.2",
+    "ansi-to-html": "0.7.2",
+    "dayjs": "1.10.7",
+    "floating-vue": "2.0.0-beta.5",
+    "fuse.js": "6.4.6",
+    "humanize-duration": "3.27.0",
+    "javascript-time-ago": "2.3.10",
+    "node-emoji": "1.11.0",
+    "pinia": "2.0.0",
+    "vue": "v3.2.20",
+    "vue-router": "4.0.10"
+  },
+  "devDependencies": {
+    "@iconify/json": "1.1.421",
+    "@types/humanize-duration": "3.27.0",
+    "@types/javascript-time-ago": "2.0.3",
+    "@types/node": "16.11.6",
+    "@types/node-emoji": "1.8.1",
+    "@typescript-eslint/eslint-plugin": "5.6.0",
+    "@typescript-eslint/parser": "5.6.0",
+    "@vitejs/plugin-vue": "1.9.4",
+    "@vue/compiler-sfc": "3.2.20",
+    "eslint": "7.32.0",
+    "eslint-config-airbnb-base": "15.0.0",
+    "eslint-config-airbnb-typescript": "16.1.0",
+    "eslint-config-prettier": "8.3.0",
+    "eslint-plugin-import": "2.25.3",
+    "eslint-plugin-prettier": "4.0.0",
+    "eslint-plugin-promise": "5.1.1",
+    "eslint-plugin-simple-import-sort": "7.0.0",
+    "eslint-plugin-vue": "7.18.0",
+    "eslint-plugin-vue-scoped-css": "1.3.0",
+    "prettier": "2.4.1",
+    "typescript": "4.4.4",
+    "unplugin-icons": "0.12.17",
+    "unplugin-vue-components": "0.17.0",
+    "vite": "2.6.13",
+    "vite-plugin-windicss": "1.4.12",
+    "vite-svg-loader": "3.0.0",
+    "vue-tsc": "0.28.10",
+    "windicss": "3.2.0"
+  }
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d5dafcfef93..35dff18eddb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11497,6 +11497,8 @@ with pkgs;
 
   woodpecker-server = callPackage ../development/tools/continuous-integration/woodpecker/server.nix { };
 
+  woodpecker-frontend = callPackage ../development/tools/continuous-integration/woodpecker/frontend.nix { };
+
   woof = callPackage ../tools/misc/woof { };
 
   wootility = callPackage ../tools/misc/wootility {
