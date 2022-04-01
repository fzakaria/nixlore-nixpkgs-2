From: "Lenz Weber" <lenz.weber@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] replay-io: init at 20220422-1d46e798ffbf-3eecf49b757b, replay-node-cli: init at 0.1.7-20220422-a26b4562ebf7-3eecf49b757b
Date: Fri, 01 Apr 2022 12:30:02 +0000
Message-ID: <166813.patch.5b22c6178eb4@nixpkgs.nixlore.dev>
In-Reply-To: <166813@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813/commits/5b22c6178eb4c90478aa566d856103de4005eb4a
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/replay-io/default.nix  | 85 +++++++++++++------
 pkgs/development/tools/replay-io/meta.json    | 12 +--
 .../tools/replay-io/replay-node-cli.patch     | 73 ----------------
 pkgs/development/tools/replay-io/update.sh    |  2 +
 4 files changed, 67 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/development/tools/replay-io/replay-node-cli.patch

diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
index ff3f125b46ed..8fae23710df1 100644
--- a/pkgs/development/tools/replay-io/default.nix
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -3,10 +3,11 @@
 let metadata = lib.importJSON ./meta.json;
 in rec {
   replay-recordreplay = stdenv.mkDerivation rec {
-    name = "replay-recordreplay";
+    pname = "replay-recordreplay";
     version = builtins.head (builtins.match ".*/linux-recordreplay-(.*).tgz"
       metadata.recordreplay.url);
-    buildInputs = [ autoPatchelfHook stdenv.cc.cc.lib openssl zlib ];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    buildInputs = [ stdenv.cc.cc.lib openssl zlib ];
 
     src = (fetchurl metadata.recordreplay);
     unpackPhase = ''
@@ -14,35 +15,35 @@ in rec {
     '';
     dontBuild = true;
     installPhase = ''
+      runHook preInstall
       cp linux-recordreplay.so $out
+      runHook postInstall
     '';
+    meta = with lib; {
+      description = "RecordReplay internal recording library";
+      homepage = "https://www.replay.io/";
+      license = lib.licenses.unfree;
+      maintainers = with maintainers; [ phryneas ];
+      platforms = [ "x86_64-linux" ];
+    };
   };
 
   replay-io = stdenv.mkDerivation rec {
-    name = "replay-io";
+    pname = "replay-io";
     version = builtins.head
       (builtins.match ".*/linux-gecko-(.*).tar.bz2" metadata.replay.url);
     srcs = fetchurl metadata.replay;
-    buildInputs = [
-      autoPatchelfHook
-      makeWrapper
-      dbus-glib
-      glib
-      gtk3
-      libX11
-      libXdamage
-      libXt
-    ];
-    patchPhase = ''
-      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} replay
-    '';
+    nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
+    buildInputs = [ dbus-glib glib gtk3 libX11 libXdamage libXt ];
     installPhase = ''
+      runHook preInstall
       mkdir -p $out/opt/replay-io
       cp -r * $out/opt/replay-io
       mkdir $out/bin
       makeWrapper $out/opt/replay-io/replay \
         $out/bin/replay-io \
         --set "RECORD_REPLAY_DRIVER" "${replay-recordreplay}"
+      runHook postInstall
     '';
 
     passthru.updateScript = ./update.sh;
@@ -65,15 +66,17 @@ in rec {
   };
 
   replay-node = stdenv.mkDerivation rec {
-    name = "replay-node";
+    pname = "replay-node";
     version = builtins.head
       (builtins.match ".*/linux-node-(.*)" metadata.replay-node.url);
-    buildInputs = [ makeWrapper autoPatchelfHook stdenv.cc.cc.lib ];
+    nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
+    buildInputs = [ stdenv.cc.cc.lib ];
 
     src = (fetchurl metadata.replay-node);
     dontUnpack = true;
     dontBuild = true;
     installPhase = ''
+      runHook preInstall
       mkdir -p $out/bin $out/opt/replay-node
       cp $src $out/opt/replay-node/node-unwrapped
       chmod +x $out/opt/replay-node/node-unwrapped
@@ -83,29 +86,59 @@ in rec {
         --set "RECORD_REPLAY_DRIVER" "${replay-recordreplay}"
 
       ln -s $out/opt/replay-node/node $out/bin/replay-node
+      runHook postInstall
     '';
+
+    meta = {
+      description =
+        "Event-driven I/O framework for the V8 JavaScript engine, patched for replay";
+      homepage = "https://github.com/RecordReplay/node";
+      license = licenses.mit;
+      maintainers = with maintainers; [ phryneas ];
+      platforms = platforms.linux;
+      mainProgram = "replay-node";
+    };
   };
 
   replay-node-cli = stdenv.mkDerivation {
-    name = "replay-node-cli";
-    version = builtins.head
+    pname = "replay-node-cli";
+    version = "0.1.7-" + builtins.head
       (builtins.match ".*/linux-node-(.*)" metadata.replay-node.url);
     src = fetchgit {
       url = "https://github.com/RecordReplay/replay-node-cli";
-      rev = "48ebf1c419285dc623ee4a78bce491cc12b64e64";
-      sha256 = "00g8q3cp5x3rca6rgdkmn266s52wgr0s3y1wmqphsgyag9pcnxz0";
+      rev = "5269c8b8e7c5c7a9618a68f883d19c11a68be837";
+      sha256 = "04d22q3dvs9vxpb9ps64pdxq9ziwgvnzdgsn6p9p0lzjagh0f5n0";
     };
-    patches = ./replay-node-cli.patch;
 
-    buildInputs = [ makeWrapper stdenv.cc.cc.lib nodejs ];
+    nativeBuildInputs = [ makeWrapper ];
+    buildInputs = [ stdenv.cc.cc.lib nodejs ];
     dontBuild = true;
     installPhase = ''
+      runHook preInstall
       mkdir -p $out/opt/replay-node-cli
       cp -r * $out/opt/replay-node-cli
-      makeWrapper $out/opt/replay-node-cli/src/bin.js \
+      makeWrapper $out/opt/replay-node-cli/bin/replay-node \
         $out/bin/replay-node \
         --prefix "PATH" ":" "${nodejs}/bin" \
-        --set "REPLAY_NODE_DIR" "${replay-node}/opt/replay-node" \
+        --set "RECORD_REPLAY_NODE_DIRECTORY" "${replay-node}/opt/replay-node"
+      runHook postInstall
     '';
+
+    meta = with lib; {
+      description =
+        "The Time Travel Debugger for Web Development - Node Command Line";
+      longDescription = ''
+        The Replay Node Command Line allows you to record node applications and debug them
+        with familiar browser dev tools.
+        You can access the browser DevTools at any point of the recording, adding new logger
+        statements and inspecting the status of variables and the current call stack.
+        Your recordings can be shared with other users for collaborative debugging.
+      '';
+      homepage = "https://www.replay.io/";
+      mainProgram = "replay-node";
+      license = lib.licenses.bsd3;
+      maintainers = with maintainers; [ phryneas ];
+      platforms = [ "x86_64-linux" ];
+    };
   };
 }
diff --git a/pkgs/development/tools/replay-io/meta.json b/pkgs/development/tools/replay-io/meta.json
index 7234643297e1..122941f731e9 100644
--- a/pkgs/development/tools/replay-io/meta.json
+++ b/pkgs/development/tools/replay-io/meta.json
@@ -1,14 +1,14 @@
 {
   "replay": {
-     "url": "https://static.replay.io/downloads/linux-gecko-20220407-8f491157fe18-c9630d84689b.tar.bz2",
-     "sha256": "059il7z1rs336bjipybn95j22qia5l2r8ijjrn8abfvqfrpi76wc"
+     "url": "https://static.replay.io/downloads/linux-gecko-20220422-1d46e798ffbf-3eecf49b757b.tar.bz2",
+     "sha256": "1s601fjca69ncvzkzwrlpvdldlmxl39gzy0g9x3rlzdlrjxl48ai"
   },
   "recordreplay": {
-     "url": "https://static.replay.io/downloads/linux-recordreplay-c9630d84689b.tgz",
-     "sha256": "0srzq74cgs521p7wmk9ql7v6sk8i2lfl49xm3ssjh1i9adzbby41"
+     "url": "https://static.replay.io/downloads/linux-recordreplay-3eecf49b757b.tgz",
+     "sha256": "0hcd5wslw7bgn3vy6fq0dmw7lzpha6xcvqilp7qnxi6dpv4q07vx"
   },
   "replay-node": {
-      "url": "https://static.replay.io/downloads/linux-node-20220404-dfd3123c41e3-4e44aca4c7ee",
-      "sha256": "1w12spdgl8y1ws3bpfvxiskqfnspkh0790r0crm5zm5wxjwpyz1s"
+      "url": "https://static.replay.io/downloads/linux-node-20220422-a26b4562ebf7-3eecf49b757b",
+      "sha256": "1l66w4fb0xz9ik2vh4cvwmi1576zf2mhf6bmjj5b3qfis40ihw7c"
   }
 }
diff --git a/pkgs/development/tools/replay-io/replay-node-cli.patch b/pkgs/development/tools/replay-io/replay-node-cli.patch
deleted file mode 100644
index d86d4435502a..000000000000
--- a/pkgs/development/tools/replay-io/replay-node-cli.patch
+++ /dev/null
@@ -1,73 +0,0 @@
-From 6159ef638ae7bc771a05f982244a73dfd11e52df Mon Sep 17 00:00:00 2001
-From: Lenz Weber <lenz.weber@mayflower.de>
-Date: Fri, 8 Apr 2022 15:11:04 +0200
-Subject: [PATCH] patch for NixOS
-
----
- src/bin.js | 17 +++++++----------
- 1 file changed, 7 insertions(+), 10 deletions(-)
- mode change 100644 => 100755 src/bin.js
-
-diff --git a/src/bin.js b/src/bin.js
-old mode 100644
-new mode 100755
-index 1c5ab19..48e81aa
---- a/src/bin.js
-+++ b/src/bin.js
-@@ -1,3 +1,5 @@
-+#!/usr/bin/env node
-+
- const fs = require("fs");
- const https = require("https");
- const { spawnSync } = require("child_process");
-@@ -7,7 +9,6 @@ Usage:
- 
- replay-node script.js ...args          Record node when running a script.
- replay-node --exec executable ...args  Record all node scripts when running an executable.
--replay-node --update                   Ensure the replay version of node is downloaded/updated.
- `;
- 
- const argv = process.argv.slice(2);
-@@ -20,12 +21,9 @@ if (!argv.length) {
- let gNeedUpdate = false;
- let gExecutable = false;
- if (argv[0] == "--update") {
--  if (argv.length > 1) {
--    console.log(`Cannot use --update with other arguments`);
--    console.log(Usage);
--    process.exit(1);
--  }
--  gNeedUpdate = true;
-+  console.log(`Cannot use --update in NixOS`);
-+  console.log(Usage);
-+  process.exit(1);
- } else if (argv[0] == "--exec") {
-   gExecutable = true;
-   argv.shift();
-@@ -47,7 +45,6 @@ function getDirectory() {
- }
- 
- async function main() {
--  await updateNode();
-   if (gNeedUpdate) {
-     process.exit(0);
-   }
-@@ -55,13 +52,13 @@ async function main() {
-   if (gExecutable) {
-     // Update the path so that the replay version of node is found first when
-     // subprocesses run.
--    process.env.PATH = `${getDirectory()}/node:` + process.env.PATH;
-+    process.env.PATH = `${process.env.REPLAY_NODE_DIR}:` + process.env.PATH;
- 
-     const rv = spawnSync(argv[0], argv.slice(1), { stdio: "inherit" });
-     process.exit(rv.status);
-   }
- 
--  const rv = spawnSync(`${getDirectory()}/node/node`, argv, { stdio: "inherit" });
-+  const rv = spawnSync(`${process.env.REPLAY_NODE_DIR}/node`, argv, { stdio: "inherit" });
-   process.exit(rv.status);
- }
- 
--- 
-2.33.1
-
diff --git a/pkgs/development/tools/replay-io/update.sh b/pkgs/development/tools/replay-io/update.sh
index 28ea5b855b2c..a1124c8db4db 100755
--- a/pkgs/development/tools/replay-io/update.sh
+++ b/pkgs/development/tools/replay-io/update.sh
@@ -1,6 +1,8 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl jq gnused
 
+set -euxo pipefail
+
 # e.g. linux-gecko-20220331-59d0a686993f-ffd8d6280276
 BUILD_ID=$(curl https://static.replay.io/downloads/linux-replay.json | jq .buildId -r)
 REVISION=$(echo $BUILD_ID | sed 's/^.*-//')
