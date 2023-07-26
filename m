From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: use buildNpmPackage
Date: Wed, 26 Jul 2023 17:05:52 +0000
Message-ID: <243664.c1652195930@nixpkgs.nixlore.dev>
In-Reply-To: <243664@nixpkgs.nixlore.dev>
References: <243664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243664#issuecomment-1652195930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thik something like
```diff
diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
index 49d0b033354..fd1215e6cbf 100644
--- a/pkgs/development/web/netlify-cli/default.nix
+++ b/pkgs/development/web/netlify-cli/default.nix
@@ -1,6 +1,6 @@
 { lib, buildNpmPackage, callPackage, esbuild_netlify, fetchFromGitHub, python3 }:

-buildNpmPackage rec {
+let
   pname = "netlify-cli";
   version = "15.9.0";

@@ -11,7 +11,28 @@ buildNpmPackage rec {
     hash = "sha256-cfQGzsZipp0HDPqVuW8QjGo23CckmOhD79r34GaY8eY=";
   };

+  site = buildNpmPackage {
+    pname = "${pname}-site";
+    inherit version src;
+    npmDepsHash = "sha256-H1FwmdL8Ba3QcAMg+AjERJwdzfFXMPTqC9zc394ujEw=";
+    postPatch = ''
+      cd site
+    '';
+    env.NODE_OPTIONS = "--openssl-legacy-provider";
+    npmBuildScript = "build:site";
+    installPhase = ''
+      runHook preInstall
+      cp -r . $out
+      runHook postInstall
+    '';
+  };
+in buildNpmPackage {
+  inherit pname version src;
+
   postPatch = ''
+    rm -r site
+    ln -s ${site} site
+
     substituteInPlace package.json --replace 'is-ci ||' 'true ||'
   '';
```
because according to https://github.com/netlify/cli/blob/main/CONTRIBUTING.md#development-process you're supposed to run `site:build:install` which simply runs `npm install` and `npm run build` in `site/`. However I'm getting an error when doing `npm run build:docs` in `site/` so I'm only doing `npm run build:site` for now. The tests are still failing.
