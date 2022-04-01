From: "Lenz Weber" <lenz.weber@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] replay-io: init at 20220401-29dd94a55ca4
Date: Fri, 01 Apr 2022 12:30:00 +0000
Message-ID: <166813.patch.32f820d64379@nixpkgs.nixlore.dev>
In-Reply-To: <166813@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813/commits/32f820d643798a1ba665243e7333f0df275fe687
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/replay-io/default.nix | 65 ++++++++++++++++++++
 pkgs/development/tools/replay-io/meta.json   | 13 ++++
 pkgs/development/tools/replay-io/update.sh   | 29 +++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 4 files changed, 109 insertions(+)
 create mode 100644 pkgs/development/tools/replay-io/default.nix
 create mode 100644 pkgs/development/tools/replay-io/meta.json
 create mode 100755 pkgs/development/tools/replay-io/update.sh

diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
new file mode 100644
index 000000000000..c209427f3cd1
--- /dev/null
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -0,0 +1,65 @@
+{stdenv, lib, fetchurl, autoPatchelfHook, makeWrapper, libcxx, libX11, libXt, libXdamage, glib, gtk3, dbus-glib, openssl }:
+let
+    metadata = lib.importJSON ./meta.json;
+in
+stdenv.mkDerivation rec {
+    name = "replay-io";
+    version = metadata.date + "-" + metadata.revision;
+    binaryName = "replay";
+    srcs = [
+      (fetchurl metadata.replay)
+      (fetchurl metadata.recordreplay-lib)
+    ];
+    sourceRoot = ".";
+    unpackPhase = ''
+      runHook preUnpack
+
+      arr=($srcs)
+      tar xf ''${arr[0]} --strip-components=1
+      tar xzf ''${arr[1]}
+
+      runHook postUnpack
+    '';
+    buildInputs = [
+        autoPatchelfHook
+        makeWrapper
+        dbus-glib
+        glib
+        gtk3
+        libX11
+        libXdamage
+        libXt
+        libcxx
+        openssl
+    ];
+    patchPhase = ''
+        patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} ${binaryName}
+    '';
+    installPhase = ''
+        mkdir -p $out
+        cp -r * $out
+        mkdir $out/bin
+        makeWrapper $out/replay \
+          $out/bin/replay-io \
+          --set "RECORD_REPLAY_DRIVER" "$out/linux-recordreplay.so"
+    '';
+
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "The Time Travel Debugger for Web Development";
+    longDescription = ''
+    Replay allows you to record and replay web applications with familiar browser dev tools.
+    You can access the browser DevTools at any point of the recording, adding new logger
+    statements and inspecting the status of the DOM, variables and the current call stack.
+    Your recordings can be shared with other users for collaborative debugging.
+    '';
+    homepage = "https://www.replay.io/";
+    downloadPage = "https://www.replay.io/";
+    mainProgram = "replay-io";
+    license = lib.licenses.mpl20;
+    maintainers = with maintainers; [ phryneas ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/development/tools/replay-io/meta.json b/pkgs/development/tools/replay-io/meta.json
new file mode 100644
index 000000000000..243358832cf8
--- /dev/null
+++ b/pkgs/development/tools/replay-io/meta.json
@@ -0,0 +1,13 @@
+{
+  "date": "20220401",
+  "build-id": "linux-gecko-20220401-e5f3493bfcff-29dd94a55ca4",
+  "revision": "29dd94a55ca4",
+  "replay": {
+     "url": "https://static.replay.io/downloads/linux-gecko-20220401-e5f3493bfcff-29dd94a55ca4.tar.bz2",
+     "sha256": "1pfk2xc8dbv08k7ns0dk8vn6qc5kasdxacf7ddpp6hdvy8i4sa0y"
+  },
+  "recordreplay-lib": {
+     "url": "https://static.replay.io/downloads/linux-recordreplay-29dd94a55ca4.tgz",
+     "sha256": "0c65qz7706hdv21395xyczvyjxgl1pa2glrv6v7cdk704h4c0c9n"
+  }
+}
diff --git a/pkgs/development/tools/replay-io/update.sh b/pkgs/development/tools/replay-io/update.sh
new file mode 100755
index 000000000000..6364a2c1d0a6
--- /dev/null
+++ b/pkgs/development/tools/replay-io/update.sh
@@ -0,0 +1,29 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused
+
+# e.g. linux-gecko-20220331-59d0a686993f-ffd8d6280276
+BUILD_ID=$(curl https://static.replay.io/downloads/linux-replay.json | jq .buildId -r)
+REVISION=$(echo $BUILD_ID | sed 's/^.*-//')
+DATE=$(echo $BUILD_ID | sed 's/^linux-gecko-\(\w*\).*/\1/')
+
+REPLAY_DL=https://static.replay.io/downloads/${BUILD_ID}.tar.bz2
+LIB_DL=https://static.replay.io/downloads/linux-recordreplay-${REVISION}.tgz
+
+REPLAY_HASH=$(nix-prefetch-url --type sha256 "${REPLAY_DL}")
+LIB_HASH=$(nix-prefetch-url --type sha256 "${LIB_DL}")
+
+cat >"${BASH_SOURCE%/*}/meta.json" <<EOF
+{
+  "date": "${DATE}",
+  "build-id": "${BUILD_ID}",
+  "revision": "${REVISION}",
+  "replay": {
+     "url": "${REPLAY_DL}",
+     "sha256": "${REPLAY_HASH}"
+  },
+  "recordreplay-lib": {
+     "url": "${LIB_DL}",
+     "sha256": "${LIB_HASH}"
+  }
+}
+EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8f24ecbd561..09239c8730a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13729,6 +13729,8 @@ in
 
   replacement = callPackage ../development/tools/misc/replacement { };
 
+  replay-io = callPackage ../development/tools/replay-io { };
+
   retdec = callPackage ../development/tools/analysis/retdec {
     stdenv = gcc8Stdenv;
   };
