From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlify-cli: use buildNpmPackage
Date: Sat, 15 Jul 2023 15:05:25 +0000
Message-ID: <243664.patch.9a3b56fd9add@nixpkgs.nixlore.dev>
In-Reply-To: <243664@nixpkgs.nixlore.dev>
References: <243664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243664/commits/9a3b56fd9addc9d8059f0a48452676ae04019175
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/netlify-cli/default.nix | 58 ++++++++++++++------
 pkgs/development/web/netlify-cli/test.nix    |  1 +
 2 files changed, 42 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
index 5f702b4b080a..49d0b0333543 100644
--- a/pkgs/development/web/netlify-cli/default.nix
+++ b/pkgs/development/web/netlify-cli/default.nix
@@ -1,17 +1,41 @@
-{ callPackage, fetchFromGitHub, lib, pkgs }:
-let
-  nodePackages = import ./composition.nix { inherit pkgs; };
-  sourceInfo = (lib.importJSON ./netlify-cli.json);
-in
-  nodePackages.package.override {
-    preRebuild = ''
-      export ESBUILD_BINARY_PATH="${pkgs.esbuild_netlify}/bin/esbuild"
-    '';
-    src = fetchFromGitHub {
-      inherit (sourceInfo) owner repo rev sha256;
-    };
-    bypassCache = true;
-    reconstructLock = true;
-    passthru.tests.test = callPackage ./test.nix { };
-    meta.maintainers = with lib.maintainers; [ roberth ];
-  }
+{ lib, buildNpmPackage, callPackage, esbuild_netlify, fetchFromGitHub, python3 }:
+
+buildNpmPackage rec {
+  pname = "netlify-cli";
+  version = "15.9.0";
+
+  src = fetchFromGitHub {
+    owner = "netlify";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-cfQGzsZipp0HDPqVuW8QjGo23CckmOhD79r34GaY8eY=";
+  };
+
+  postPatch = ''
+    substituteInPlace package.json --replace 'is-ci ||' 'true ||'
+  '';
+
+  npmDepsHash = "sha256-cs37SFom2fR9yuGNmyZ5QATiE2P/WiBNyqF+54VdGDQ=";
+
+  nativeBuildInputs = [
+    python3
+  ];
+
+  npmInstallFlagsArray = [
+    "--omit=dev"
+  ];
+
+  env.ESBUILD_BINARY_PATH = "${esbuild_netlify}/bin/esbuild";
+
+  dontNpmBuild = true;
+
+  passthru.tests.test = callPackage ./test.nix { };
+
+  meta = with lib; {
+    description = "Netlify Command Line Interface";
+    homepage = "https://github.com/netlify/cli";
+    changelog = "https://github.com/netlify/cli/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/web/netlify-cli/test.nix b/pkgs/development/web/netlify-cli/test.nix
index d25c6c48936b..0c59af24d3b3 100644
--- a/pkgs/development/web/netlify-cli/test.nix
+++ b/pkgs/development/web/netlify-cli/test.nix
@@ -18,6 +18,7 @@ runCommand "netlify-cli-test" {
 } ''
   mkdir home
   export HOME=$PWD/home
+  export BROWSER=none
 
   # Create a simple site
   echo '<h1>hi</h1>' >index.html
