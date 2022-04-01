From: "Lenz Weber" <lenz.weber@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] init replay-node-cli at 20220404-dfd3123c41e3-4e44aca4c7ee
Date: Fri, 01 Apr 2022 12:30:01 +0000
Message-ID: <166813.patch.a89a633845c3@nixpkgs.nixlore.dev>
In-Reply-To: <166813@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813/commits/a89a633845c343652e09cd7c25657ad6fb282910
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/replay-io/default.nix  | 148 ++++++++++++------
 pkgs/development/tools/replay-io/meta.json    |  17 +-
 .../tools/replay-io/replay-node-cli.patch     |  73 +++++++++
 pkgs/development/tools/replay-io/update.sh    |  18 +--
 pkgs/top-level/all-packages.nix               |   3 +-
 5 files changed, 190 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/development/tools/replay-io/replay-node-cli.patch

diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
index c209427f3cd1..ff3f125b46ed 100644
--- a/pkgs/development/tools/replay-io/default.nix
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -1,65 +1,111 @@
-{stdenv, lib, fetchurl, autoPatchelfHook, makeWrapper, libcxx, libX11, libXt, libXdamage, glib, gtk3, dbus-glib, openssl }:
-let
-    metadata = lib.importJSON ./meta.json;
-in
-stdenv.mkDerivation rec {
-    name = "replay-io";
-    version = metadata.date + "-" + metadata.revision;
-    binaryName = "replay";
-    srcs = [
-      (fetchurl metadata.replay)
-      (fetchurl metadata.recordreplay-lib)
-    ];
-    sourceRoot = ".";
-    unpackPhase = ''
-      runHook preUnpack
+{ stdenv, lib, fetchurl, fetchgit, autoPatchelfHook, makeWrapper, libcxx, libX11
+, libXt, libXdamage, glib, gtk3, dbus-glib, openssl, nodejs, zlib }:
+let metadata = lib.importJSON ./meta.json;
+in rec {
+  replay-recordreplay = stdenv.mkDerivation rec {
+    name = "replay-recordreplay";
+    version = builtins.head (builtins.match ".*/linux-recordreplay-(.*).tgz"
+      metadata.recordreplay.url);
+    buildInputs = [ autoPatchelfHook stdenv.cc.cc.lib openssl zlib ];
 
-      arr=($srcs)
-      tar xf ''${arr[0]} --strip-components=1
-      tar xzf ''${arr[1]}
-
-      runHook postUnpack
+    src = (fetchurl metadata.recordreplay);
+    unpackPhase = ''
+      tar xzf $src
     '';
+    dontBuild = true;
+    installPhase = ''
+      cp linux-recordreplay.so $out
+    '';
+  };
+
+  replay-io = stdenv.mkDerivation rec {
+    name = "replay-io";
+    version = builtins.head
+      (builtins.match ".*/linux-gecko-(.*).tar.bz2" metadata.replay.url);
+    srcs = fetchurl metadata.replay;
     buildInputs = [
-        autoPatchelfHook
-        makeWrapper
-        dbus-glib
-        glib
-        gtk3
-        libX11
-        libXdamage
-        libXt
-        libcxx
-        openssl
+      autoPatchelfHook
+      makeWrapper
+      dbus-glib
+      glib
+      gtk3
+      libX11
+      libXdamage
+      libXt
     ];
     patchPhase = ''
-        patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} ${binaryName}
+      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} replay
     '';
     installPhase = ''
-        mkdir -p $out
-        cp -r * $out
-        mkdir $out/bin
-        makeWrapper $out/replay \
-          $out/bin/replay-io \
-          --set "RECORD_REPLAY_DRIVER" "$out/linux-recordreplay.so"
+      mkdir -p $out/opt/replay-io
+      cp -r * $out/opt/replay-io
+      mkdir $out/bin
+      makeWrapper $out/opt/replay-io/replay \
+        $out/bin/replay-io \
+        --set "RECORD_REPLAY_DRIVER" "${replay-recordreplay}"
     '';
 
+    passthru.updateScript = ./update.sh;
 
-  passthru.updateScript = ./update.sh;
+    meta = with lib; {
+      description = "The Time Travel Debugger for Web Development";
+      longDescription = ''
+        Replay allows you to record and replay web applications with familiar browser dev tools.
+        You can access the browser DevTools at any point of the recording, adding new logger
+        statements and inspecting the status of the DOM, variables and the current call stack.
+        Your recordings can be shared with other users for collaborative debugging.
+      '';
+      homepage = "https://www.replay.io/";
+      downloadPage = "https://www.replay.io/";
+      mainProgram = "replay-io";
+      license = lib.licenses.mpl20;
+      maintainers = with maintainers; [ phryneas ];
+      platforms = [ "x86_64-linux" ];
+    };
+  };
+
+  replay-node = stdenv.mkDerivation rec {
+    name = "replay-node";
+    version = builtins.head
+      (builtins.match ".*/linux-node-(.*)" metadata.replay-node.url);
+    buildInputs = [ makeWrapper autoPatchelfHook stdenv.cc.cc.lib ];
+
+    src = (fetchurl metadata.replay-node);
+    dontUnpack = true;
+    dontBuild = true;
+    installPhase = ''
+      mkdir -p $out/bin $out/opt/replay-node
+      cp $src $out/opt/replay-node/node-unwrapped
+      chmod +x $out/opt/replay-node/node-unwrapped
+
+      makeWrapper $out/opt/replay-node/node-unwrapped \
+        $out/opt/replay-node/node \
+        --set "RECORD_REPLAY_DRIVER" "${replay-recordreplay}"
 
-  meta = with lib; {
-    description = "The Time Travel Debugger for Web Development";
-    longDescription = ''
-    Replay allows you to record and replay web applications with familiar browser dev tools.
-    You can access the browser DevTools at any point of the recording, adding new logger
-    statements and inspecting the status of the DOM, variables and the current call stack.
-    Your recordings can be shared with other users for collaborative debugging.
+      ln -s $out/opt/replay-node/node $out/bin/replay-node
+    '';
+  };
+
+  replay-node-cli = stdenv.mkDerivation {
+    name = "replay-node-cli";
+    version = builtins.head
+      (builtins.match ".*/linux-node-(.*)" metadata.replay-node.url);
+    src = fetchgit {
+      url = "https://github.com/RecordReplay/replay-node-cli";
+      rev = "48ebf1c419285dc623ee4a78bce491cc12b64e64";
+      sha256 = "00g8q3cp5x3rca6rgdkmn266s52wgr0s3y1wmqphsgyag9pcnxz0";
+    };
+    patches = ./replay-node-cli.patch;
+
+    buildInputs = [ makeWrapper stdenv.cc.cc.lib nodejs ];
+    dontBuild = true;
+    installPhase = ''
+      mkdir -p $out/opt/replay-node-cli
+      cp -r * $out/opt/replay-node-cli
+      makeWrapper $out/opt/replay-node-cli/src/bin.js \
+        $out/bin/replay-node \
+        --prefix "PATH" ":" "${nodejs}/bin" \
+        --set "REPLAY_NODE_DIR" "${replay-node}/opt/replay-node" \
     '';
-    homepage = "https://www.replay.io/";
-    downloadPage = "https://www.replay.io/";
-    mainProgram = "replay-io";
-    license = lib.licenses.mpl20;
-    maintainers = with maintainers; [ phryneas ];
-    platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/development/tools/replay-io/meta.json b/pkgs/development/tools/replay-io/meta.json
index 243358832cf8..7234643297e1 100644
--- a/pkgs/development/tools/replay-io/meta.json
+++ b/pkgs/development/tools/replay-io/meta.json
@@ -1,13 +1,14 @@
 {
-  "date": "20220401",
-  "build-id": "linux-gecko-20220401-e5f3493bfcff-29dd94a55ca4",
-  "revision": "29dd94a55ca4",
   "replay": {
-     "url": "https://static.replay.io/downloads/linux-gecko-20220401-e5f3493bfcff-29dd94a55ca4.tar.bz2",
-     "sha256": "1pfk2xc8dbv08k7ns0dk8vn6qc5kasdxacf7ddpp6hdvy8i4sa0y"
+     "url": "https://static.replay.io/downloads/linux-gecko-20220407-8f491157fe18-c9630d84689b.tar.bz2",
+     "sha256": "059il7z1rs336bjipybn95j22qia5l2r8ijjrn8abfvqfrpi76wc"
   },
-  "recordreplay-lib": {
-     "url": "https://static.replay.io/downloads/linux-recordreplay-29dd94a55ca4.tgz",
-     "sha256": "0c65qz7706hdv21395xyczvyjxgl1pa2glrv6v7cdk704h4c0c9n"
+  "recordreplay": {
+     "url": "https://static.replay.io/downloads/linux-recordreplay-c9630d84689b.tgz",
+     "sha256": "0srzq74cgs521p7wmk9ql7v6sk8i2lfl49xm3ssjh1i9adzbby41"
+  },
+  "replay-node": {
+      "url": "https://static.replay.io/downloads/linux-node-20220404-dfd3123c41e3-4e44aca4c7ee",
+      "sha256": "1w12spdgl8y1ws3bpfvxiskqfnspkh0790r0crm5zm5wxjwpyz1s"
   }
 }
diff --git a/pkgs/development/tools/replay-io/replay-node-cli.patch b/pkgs/development/tools/replay-io/replay-node-cli.patch
new file mode 100644
index 000000000000..d86d4435502a
--- /dev/null
+++ b/pkgs/development/tools/replay-io/replay-node-cli.patch
@@ -0,0 +1,73 @@
+From 6159ef638ae7bc771a05f982244a73dfd11e52df Mon Sep 17 00:00:00 2001
+From: Lenz Weber <lenz.weber@mayflower.de>
+Date: Fri, 8 Apr 2022 15:11:04 +0200
+Subject: [PATCH] patch for NixOS
+
+---
+ src/bin.js | 17 +++++++----------
+ 1 file changed, 7 insertions(+), 10 deletions(-)
+ mode change 100644 => 100755 src/bin.js
+
+diff --git a/src/bin.js b/src/bin.js
+old mode 100644
+new mode 100755
+index 1c5ab19..48e81aa
+--- a/src/bin.js
++++ b/src/bin.js
+@@ -1,3 +1,5 @@
++#!/usr/bin/env node
++
+ const fs = require("fs");
+ const https = require("https");
+ const { spawnSync } = require("child_process");
+@@ -7,7 +9,6 @@ Usage:
+ 
+ replay-node script.js ...args          Record node when running a script.
+ replay-node --exec executable ...args  Record all node scripts when running an executable.
+-replay-node --update                   Ensure the replay version of node is downloaded/updated.
+ `;
+ 
+ const argv = process.argv.slice(2);
+@@ -20,12 +21,9 @@ if (!argv.length) {
+ let gNeedUpdate = false;
+ let gExecutable = false;
+ if (argv[0] == "--update") {
+-  if (argv.length > 1) {
+-    console.log(`Cannot use --update with other arguments`);
+-    console.log(Usage);
+-    process.exit(1);
+-  }
+-  gNeedUpdate = true;
++  console.log(`Cannot use --update in NixOS`);
++  console.log(Usage);
++  process.exit(1);
+ } else if (argv[0] == "--exec") {
+   gExecutable = true;
+   argv.shift();
+@@ -47,7 +45,6 @@ function getDirectory() {
+ }
+ 
+ async function main() {
+-  await updateNode();
+   if (gNeedUpdate) {
+     process.exit(0);
+   }
+@@ -55,13 +52,13 @@ async function main() {
+   if (gExecutable) {
+     // Update the path so that the replay version of node is found first when
+     // subprocesses run.
+-    process.env.PATH = `${getDirectory()}/node:` + process.env.PATH;
++    process.env.PATH = `${process.env.REPLAY_NODE_DIR}:` + process.env.PATH;
+ 
+     const rv = spawnSync(argv[0], argv.slice(1), { stdio: "inherit" });
+     process.exit(rv.status);
+   }
+ 
+-  const rv = spawnSync(`${getDirectory()}/node/node`, argv, { stdio: "inherit" });
++  const rv = spawnSync(`${process.env.REPLAY_NODE_DIR}/node`, argv, { stdio: "inherit" });
+   process.exit(rv.status);
+ }
+ 
+-- 
+2.33.1
+
diff --git a/pkgs/development/tools/replay-io/update.sh b/pkgs/development/tools/replay-io/update.sh
index 6364a2c1d0a6..28ea5b855b2c 100755
--- a/pkgs/development/tools/replay-io/update.sh
+++ b/pkgs/development/tools/replay-io/update.sh
@@ -4,26 +4,26 @@
 # e.g. linux-gecko-20220331-59d0a686993f-ffd8d6280276
 BUILD_ID=$(curl https://static.replay.io/downloads/linux-replay.json | jq .buildId -r)
 REVISION=$(echo $BUILD_ID | sed 's/^.*-//')
-DATE=$(echo $BUILD_ID | sed 's/^linux-gecko-\(\w*\).*/\1/')
+NODE_BUILD_ID=$(curl https://static.replay.io/downloads/linux-replay-node.json | jq .buildId -r)
 
 REPLAY_DL=https://static.replay.io/downloads/${BUILD_ID}.tar.bz2
 LIB_DL=https://static.replay.io/downloads/linux-recordreplay-${REVISION}.tgz
+NODE_DL=https://static.replay.io/downloads/${NODE_BUILD_ID}
 
-REPLAY_HASH=$(nix-prefetch-url --type sha256 "${REPLAY_DL}")
-LIB_HASH=$(nix-prefetch-url --type sha256 "${LIB_DL}")
 
 cat >"${BASH_SOURCE%/*}/meta.json" <<EOF
 {
-  "date": "${DATE}",
-  "build-id": "${BUILD_ID}",
-  "revision": "${REVISION}",
   "replay": {
      "url": "${REPLAY_DL}",
-     "sha256": "${REPLAY_HASH}"
+     "sha256": "$(nix-prefetch-url --type sha256 "${REPLAY_DL}")"
   },
-  "recordreplay-lib": {
+  "recordreplay": {
      "url": "${LIB_DL}",
-     "sha256": "${LIB_HASH}"
+     "sha256": "$(nix-prefetch-url --type sha256 "${LIB_DL}")"
+  },
+  "replay-node": {
+      "url": "${NODE_DL}",
+      "sha256": "$(nix-prefetch-url --type sha256 "${NODE_DL}")"
   }
 }
 EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09239c8730a0..3900fe66ec54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13729,7 +13729,8 @@ in
 
   replacement = callPackage ../development/tools/misc/replacement { };
 
-  replay-io = callPackage ../development/tools/replay-io { };
+  inherit (callPackage ../development/tools/replay-io { })
+    replay-io replay-node-cli;
 
   retdec = callPackage ../development/tools/analysis/retdec {
     stdenv = gcc8Stdenv;
