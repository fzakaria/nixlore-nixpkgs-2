From: "Lenz Weber" <mail@lenzw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] use `stripRoot: false`
Date: Fri, 01 Apr 2022 12:30:06 +0000
Message-ID: <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
In-Reply-To: <166813@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813/commits/9668f99fa2d4f316598052136cd6279f1c892f99
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/replay-io/default.nix | 10 ++++------
 pkgs/development/tools/replay-io/meta.json   |  3 ++-
 pkgs/development/tools/replay-io/update.sh   |  3 ++-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
index 73646fd7f7c2..744736657a7b 100644
--- a/pkgs/development/tools/replay-io/default.nix
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -1,5 +1,6 @@
-{ stdenv, lib, fetchurl, fetchFromGitHub, autoPatchelfHook, makeWrapper, libcxx, libX11
-, libXt, libXdamage, glib, gtk3, dbus-glib, openssl, nodejs, zlib }:
+{ stdenv, lib, fetchurl, fetchFromGitHub, autoPatchelfHook, makeWrapper, libcxx
+, libX11, libXt, libXdamage, glib, gtk3, dbus-glib, openssl, nodejs, zlib
+, fetchzip }:
 let metadata = lib.importJSON ./meta.json;
 in rec {
   replay-recordreplay = stdenv.mkDerivation rec {
@@ -9,10 +10,7 @@ in rec {
     nativeBuildInputs = [ autoPatchelfHook ];
     buildInputs = [ stdenv.cc.cc.lib openssl zlib ];
 
-    src = (fetchurl metadata.recordreplay);
-    unpackPhase = ''
-      tar xzf $src
-    '';
+    src = (fetchzip metadata.recordreplay);
     dontBuild = true;
     installPhase = ''
       runHook preInstall
diff --git a/pkgs/development/tools/replay-io/meta.json b/pkgs/development/tools/replay-io/meta.json
index 4d27c68cc0dc..1afc5c10dfa6 100644
--- a/pkgs/development/tools/replay-io/meta.json
+++ b/pkgs/development/tools/replay-io/meta.json
@@ -5,7 +5,8 @@
   },
   "recordreplay": {
      "url": "https://static.replay.io/downloads/linux-recordreplay-a9c63f38ea9b.tgz",
-     "sha256": "09wilv2za2kj00gwqzrhjckj464j9sjhijvg7a8lgpsz6djnd9l4"
+     "sha256": "032x9wiw4jcdkn0wjgr5j3pc4parrdy5n4r8bgmfxsldg5j48hmk",
+     "stripRoot": false
   },
   "replay-node": {
       "url": "https://static.replay.io/downloads/linux-node-20220506-096c12cb47eb-a1d05f422dff",
diff --git a/pkgs/development/tools/replay-io/update.sh b/pkgs/development/tools/replay-io/update.sh
index 3cab15a067f8..49f68d6677ed 100755
--- a/pkgs/development/tools/replay-io/update.sh
+++ b/pkgs/development/tools/replay-io/update.sh
@@ -21,7 +21,8 @@ cat >"${BASH_SOURCE%/*}/meta.json" <<EOF
   },
   "recordreplay": {
      "url": "${LIB_DL}",
-     "sha256": "$(nix-prefetch-url --type sha256 "${LIB_DL}")"
+     "sha256": "$(nix-prefetch-url --type sha256 --unpack "${LIB_DL}")",
+     "stripRoot": false
   },
   "replay-node": {
       "url": "${NODE_DL}",
