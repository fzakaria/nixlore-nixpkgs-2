From: "Lenz Weber" <mail@lenzw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] apply feedback
Date: Fri, 01 Apr 2022 12:30:04 +0000
Message-ID: <166813.patch.0b15c84ebfad@nixpkgs.nixlore.dev>
In-Reply-To: <166813@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813/commits/0b15c84ebfad1ed2830915da1067db43b8cee6ff
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/replay-io/default.nix | 13 ++++++-------
 pkgs/development/tools/replay-io/update.sh   |  2 +-
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
index 78228affcda3..73646fd7f7c2 100644
--- a/pkgs/development/tools/replay-io/default.nix
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, fetchgit, autoPatchelfHook, makeWrapper, libcxx, libX11
+{ stdenv, lib, fetchurl, fetchFromGitHub, autoPatchelfHook, makeWrapper, libcxx, libX11
 , libXt, libXdamage, glib, gtk3, dbus-glib, openssl, nodejs, zlib }:
 let metadata = lib.importJSON ./meta.json;
 in rec {
@@ -90,8 +90,7 @@ in rec {
     '';
 
     meta = with lib; {
-      description =
-        "Event-driven I/O framework for the V8 JavaScript engine, patched for replay";
+      description = "Event-driven I/O framework for the V8 JavaScript engine, patched for replay";
       homepage = "https://github.com/RecordReplay/node";
       license = licenses.mit;
       maintainers = with maintainers; [ phryneas ];
@@ -104,8 +103,9 @@ in rec {
     pname = "replay-node-cli";
     version = "0.1.7-" + builtins.head
       (builtins.match ".*/linux-node-(.*)" metadata.replay-node.url);
-    src = fetchgit {
-      url = "https://github.com/RecordReplay/replay-node-cli";
+    src = fetchFromGitHub {
+      owner = "RecordReplay";
+      repo = "replay-node-cli";
       rev = "5269c8b8e7c5c7a9618a68f883d19c11a68be837";
       sha256 = "04d22q3dvs9vxpb9ps64pdxq9ziwgvnzdgsn6p9p0lzjagh0f5n0";
     };
@@ -125,8 +125,7 @@ in rec {
     '';
 
     meta = with lib; {
-      description =
-        "The Time Travel Debugger for Web Development - Node Command Line";
+      description = "The Time Travel Debugger for Web Development - Node Command Line";
       longDescription = ''
         The Replay Node Command Line allows you to record node applications and debug them
         with familiar browser dev tools.
diff --git a/pkgs/development/tools/replay-io/update.sh b/pkgs/development/tools/replay-io/update.sh
index a1124c8db4db..3cab15a067f8 100755
--- a/pkgs/development/tools/replay-io/update.sh
+++ b/pkgs/development/tools/replay-io/update.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl jq gnused
 
-set -euxo pipefail
+set -euo pipefail
 
 # e.g. linux-gecko-20220331-59d0a686993f-ffd8d6280276
 BUILD_ID=$(curl https://static.replay.io/downloads/linux-replay.json | jq .buildId -r)
