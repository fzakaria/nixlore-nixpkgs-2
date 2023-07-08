From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Sat, 08 Jul 2023 13:01:26 +0000
Message-ID: <241339.r1520703916@nixpkgs.nixlore.dev>
In-Reply-To: <241339@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#pullrequestreview-1520703916
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Removed IFD and fixed eval:

```patch
diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
index e5615d9725e..0f149f04f19 100644
--- a/pkgs/development/tools/prettierd/default.nix
+++ b/pkgs/development/tools/prettierd/default.nix
@@ -1,10 +1,9 @@
 { lib
 , mkYarnPackage
+, fetchYarnDeps
 , fetchFromGitHub
-, nodejs
 , makeWrapper
 , extraFlags ? [ ]
-,
 }:
 mkYarnPackage rec {
   pname = "prettierd";
@@ -17,18 +16,22 @@ mkYarnPackage rec {
     hash = "sha256-GTukjkA/53N9ICdfCJr5HAqhdL5T0pth6zAk8Fu/cis=";
   };
 
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-32wMwkVgO5DQuROWnujVGNeCAUq1D6jJurecsD2ROOU=";
+  };
+
+  packageJSON = ./package.json;
+
   nativeBuildInputs = [ makeWrapper ];
 
   buildPhase = ''
     runHook preBuild
-    yarn prepare
-    yarn build
-    runHook postBuild
-  '';
 
-  postInstall = ''
-    wrapProgram "$out/bin/prettierd" --prefix PATH : "${nodejs}/bin" \
-      ${lib.concatStringsSep "\n" (map (a: "--add-flags ${builtins.toJSON a}") extraFlags)}
+    export HOME=$(mktemp -d)
+    yarn --offline build
+
+    runHook postBuild
   '';
 
   doDist = false;
diff --git a/pkgs/development/tools/prettierd/package.json b/pkgs/development/tools/prettierd/package.json
new file mode 100644
index 00000000000..8769bac80c7
--- /dev/null
+++ b/pkgs/development/tools/prettierd/package.json
@@ -0,0 +1,46 @@
+{
+  "name": "@fsouza/prettierd",
+  "version": "0.23.4",
+  "description": "prettier, as a daemon",
+  "bin": {
+    "prettierd": "./bin/prettierd"
+  },
+  "scripts": {
+    "prepare": "yarn build",
+    "build": "tsc -b",
+    "run": "node bin/prettierd",
+    "start": "node bin/prettierd start",
+    "prettier:check": "prettier --check .",
+    "prettier:fix": "prettier --write ."
+  },
+  "repository": {
+    "type": "git",
+    "url": "git+https://github.com/fsouza/prettierd.git"
+  },
+  "author": "Francisco Souza",
+  "license": "ISC",
+  "bugs": {
+    "url": "https://github.com/fsouza/prettierd/issues"
+  },
+  "homepage": "https://github.com/fsouza/prettierd",
+  "devDependencies": {
+    "@types/node": "^20.2.5",
+    "@types/prettier": "^2.7.2",
+    "typescript": "^5.0.4"
+  },
+  "dependencies": {
+    "core_d": "^5.0.1",
+    "nanolru": "^1.0.0",
+    "prettier": "^2.8.8"
+  },
+  "files": [
+    "bin",
+    "dist",
+    "LICENSE",
+    "README.md"
+  ],
+  "optionalDependencies": {
+    "@babel/parser": "^7.22.3",
+    "@typescript-eslint/typescript-estree": "^5.59.7"
+  }
+}
```

I am still not a fan of the `wrapProgram` you use in `postInstall`, as I'd argue, additional command line arguments should be exposed via some sort of module and not in the package definition itself.
But if you prefer it this way anyway, feel free to add it again.

Anyhow, thank you for your patience! :)
