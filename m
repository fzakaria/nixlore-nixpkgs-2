From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Thu, 21 Oct 2021 11:22:12 +0000
Message-ID: <119110.c948513319@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-948513319
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turned out to rewrite the module for peertube-server:
```diff
diff --git a/pkgs/servers/peertube/build-client.nix b/pkgs/servers/peertube/build-client.nix
index 122d7e383b9..80842a826c7 100644
--- a/pkgs/servers/peertube/build-client.nix
+++ b/pkgs/servers/peertube/build-client.nix
@@ -35,7 +35,7 @@ rec {

     buildPhase = ''
       export ESBUILD_BINARY_PATH="${esbuild_locked}/bin/esbuild"
-      ln -s ${server.modules}/node_modules .
+      ln -s ${server.dist}/dist/node_modules .
       cp -a ${modules}/node_modules client
       chmod -R +w ./client/node_modules
       npm run build:client
diff --git a/pkgs/servers/peertube/build-server.nix b/pkgs/servers/peertube/build-server.nix
index fbdb64edc29..32c4ea4482d 100644
--- a/pkgs/servers/peertube/build-server.nix
+++ b/pkgs/servers/peertube/build-server.nix
@@ -1,33 +1,42 @@
-{ stdenv, yarnModulesConfig, mkYarnModulesFixed, sources, version, nodejs }:
+{ stdenv, sources, version, fetchYarnDeps, fixup_yarn_lock, nodejs, yarn}:
 rec {
-  modules = mkYarnModulesFixed rec {
-    inherit version;
-    pname = "peertube-server-yarn-modules";
-    name = "${pname}-${version}";
-    packageJSON = "${sources}/package.json";
+  yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${sources}/yarn.lock";
-    yarnNix = ./yarn/server.nix;
-    pkgConfig = yarnModulesConfig;
+    sha256 = "0zyxf1km79w6329jay4bcpw5bgvhnvmvl11r9hka5c6s46d3ms7n";
   };
   dist = stdenv.mkDerivation {
     inherit version;
     pname = "peertube-server";
     src = sources;

-    nativeBuildInputs = [ nodejs ];
-
-    postPatch = ''
-      patchShebangs scripts
-    '';
+    nativeBuildInputs = [ fixup_yarn_lock nodejs yarn];

     buildPhase = ''
-      ln -s ${modules}/node_modules .
+      # Build node-modules
+      mkdir $TMP/offline-cache
+      cd $TMP/offline-cache
+      export HOME=$TMP/offline-cache
+      cp $src/package.json $TMP/offline-cache/package.json
+      cp $src/yarn.lock $TMP/offline-cache/yarn.lock
+      chmod +w $TMP/offline-cache/yarn.lock
+      fixup_yarn_lock $TMP/offline-cache/yarn.lock
+      yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
+      yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts
+      patchShebangs ./node_modules
+
+      # Build PeerTube server
+      cd $TMP/source
+      export HOME=$TMP/source
+      mv $TMP/offline-cache/yarn.lock $TMP/source/yarn.lock
+      mv $TMP/offline-cache/node_modules $TMP/source
+      patchShebangs ./scripts
       npm run build:server
     '';

     installPhase = ''
       mkdir $out
-      cp -a ./dist $out
+      mv ./dist $out
+      mv ./node_modules $out/dist
     '';
   };
 }
diff --git a/pkgs/servers/peertube/build-tools.nix b/pkgs/servers/peertube/build-tools.nix
index 1fb73f5853a..fbd50938c27 100644
--- a/pkgs/servers/peertube/build-tools.nix
+++ b/pkgs/servers/peertube/build-tools.nix
@@ -21,7 +21,7 @@ rec {
     '';

     buildPhase = ''
-      ln -s ${server.modules}/node_modules .
+      ln -s ${server.dist}/dist/node_modules .
       ln -s ${modules}/node_modules server/tools/
       npm run tsc -- --build ./server/tools/tsconfig.json
     '';
diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index d1ff98aa513..8172ee235fe 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -61,7 +61,7 @@ let
   });

   server = callPackage ./build-server.nix {
-    inherit version yarnModulesConfig mkYarnModulesFixed;
+    inherit version;
     sources = source;
   };

@@ -87,7 +87,6 @@ in stdenv.mkDerivation rec {
     cp -a $src/scripts $out/scripts
     cp -a $src/support $out/support
     cp $src/{CREDITS.md,FAQ.md,LICENSE,README.md,package.json,tsconfig.json,yarn.lock} $out
-    ln -s ${server.modules}/node_modules $out/dist
     cp -a ${server.dist}/dist $out
     ln -s ${tools.modules}/node_modules $out/dist/server/tools
     cp -a ${tools.dist}/dist/server/tools $out/dist/server

```
For peertube-tools does not work:
```diff
diff --git a/pkgs/servers/peertube/build-tools.nix b/pkgs/servers/peertube/build-tools.nix
index fbd50938c27..c6613eeec9e 100644
--- a/pkgs/servers/peertube/build-tools.nix
+++ b/pkgs/servers/peertube/build-tools.nix
@@ -1,29 +1,28 @@
-{ stdenv, yarnModulesConfig, mkYarnModulesFixed, server, sources, version, nodejs, yarn }:
+{ stdenv, sources, version, server, fetchYarnDeps, fixup_yarn_lock, nodejs, yarn}:
 rec {
-  modules = mkYarnModulesFixed rec {
-    inherit version;
-    pname = "peertube-tools-yarn-modules";
-    name = "${pname}-${version}";
-    packageJSON = "${sources}/server/tools/package.json";
+  yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${sources}/server/tools/yarn.lock";
-    yarnNix = ./yarn/tools.nix;
-    pkgConfig = yarnModulesConfig;
+    sha256 = "12xmwc8lnalcpx3nww457avn5zw04ly4pp4kjxkvhsqs69arfl2m";
   };
   dist = stdenv.mkDerivation {
     inherit version;
     pname = "peertube-tools";
     src = sources;

-    nativeBuildInputs = [ nodejs yarn ];
-
-    postPatch = ''
-      patchShebangs scripts
-    '';
+    nativeBuildInputs = [ fixup_yarn_lock nodejs yarn ];

     buildPhase = ''
-      ln -s ${server.dist}/dist/node_modules .
-      ln -s ${modules}/node_modules server/tools/
-      npm run tsc -- --build ./server/tools/tsconfig.json
+      # Build node-modules
+      mkdir $TMP/offline-cache
+      cd $TMP/offline-cache
+      export HOME=$TMP/offline-cache
+      cp $src/package.json $TMP/offline-cache/package.json
+      cp $src/yarn.lock $TMP/offline-cache/yarn.lock
+      chmod +w $TMP/offline-cache/yarn.lock
+      fixup_yarn_lock $TMP/offline-cache/yarn.lock
+      yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
+      yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts
+      patchShebangs ./node_modules
     '';

     installPhase = ''
diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index 8172ee235fe..4da4a09ee7c 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -66,7 +66,7 @@ let
   };

   tools = callPackage ./build-tools.nix {
-    inherit server version yarnModulesConfig mkYarnModulesFixed;
+    inherit server version;
     sources = source;
   };

@@ -88,7 +88,7 @@ in stdenv.mkDerivation rec {
     cp -a $src/support $out/support
     cp $src/{CREDITS.md,FAQ.md,LICENSE,README.md,package.json,tsconfig.json,yarn.lock} $out
     cp -a ${server.dist}/dist $out
-    ln -s ${tools.modules}/node_modules $out/dist/server/tools
+    ln -s ${tools.dist}/node_modules $out/dist/server/tools
     cp -a ${tools.dist}/dist/server/tools $out/dist/server
     ln -s ${client.modules}/node_modules $out/client
     cp -a ${client.dist}/dist $out/client

```
Error:
```
  building
  yarn config v1.22.15
  success Set "yarn-offline-mirror" to "/nix/store/7f4n6wc3af0b23y8ma07yhr08q09ahg8-offline".
  Done in 0.07s.
  yarn install v1.22.15
  [1/4] Resolving packages...
  [2/4] Fetching packages...
  [] 0/1324error Can't make a request in offline mode ("https://registry.yarnpkg.com/_aws_crypto_sha256_browser___sha256_browser_1.1.1.tgz")
  info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.

cannot build derivation '/nix/store/3zpavng6gdjjbgq4zvl1d5l20l91by8h-peertube-3.4.1.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]

```
