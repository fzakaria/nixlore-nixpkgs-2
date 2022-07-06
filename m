From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use runtimeShell
Date: Wed, 06 Jul 2022 20:16:28 +0000
Message-ID: <180387.patch.39aa32235549@nixpkgs.nixlore.dev>
In-Reply-To: <180387@nixpkgs.nixlore.dev>
References: <180387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180387/commits/39aa322355499bbb03f29a59a0e466c37bcd0610
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/faust/faust2alqt.nix | 3 ++-
 pkgs/applications/audio/faust/faust2jaqt.nix | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/faust/faust2alqt.nix b/pkgs/applications/audio/faust/faust2alqt.nix
index f4f4af6fa43f..6bf284e5fb23 100644
--- a/pkgs/applications/audio/faust/faust2alqt.nix
+++ b/pkgs/applications/audio/faust/faust2alqt.nix
@@ -2,6 +2,7 @@
 , alsa-lib
 , qtbase
 , writeText
+, runtimeShell
 }:
 
 faust.wrapWithBuildEnv rec {
@@ -20,7 +21,7 @@ faust.wrapWithBuildEnv rec {
     for p in $FILES; do
       binary=$(basename --suffix=.dsp "$p")
       touch "$binary"-temp-wrap.sh
-      echo '#!/usr/bin/env bash' >> "$binary"-temp-wrap.sh
+      echo '#!${runtimeShell}' >> "$binary"-temp-wrap.sh
       echo 'export QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}' >> "$binary"-temp-wrap.sh
       echo "./."$binary"-wrapped" >> "$binary"-temp-wrap.sh
       mv "$binary" ."$binary"-wrapped
diff --git a/pkgs/applications/audio/faust/faust2jaqt.nix b/pkgs/applications/audio/faust/faust2jaqt.nix
index b80e8d94a582..5a6559e2bc65 100644
--- a/pkgs/applications/audio/faust/faust2jaqt.nix
+++ b/pkgs/applications/audio/faust/faust2jaqt.nix
@@ -5,6 +5,7 @@
 , alsa-lib
 , which
 , writeText
+, runtimeShell
 }:
 
 faust.wrapWithBuildEnv rec {
@@ -31,7 +32,7 @@ faust.wrapWithBuildEnv rec {
     for p in $FILES; do
       binary=$(basename --suffix=.dsp "$p")
       touch "$binary"-temp-wrap.sh
-      echo '#!/usr/bin/env bash' >> "$binary"-temp-wrap.sh
+      echo '#!${runtimeShell}' >> "$binary"-temp-wrap.sh
       echo 'export QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}' >> "$binary"-temp-wrap.sh
       echo "./."$binary"-wrapped" >> "$binary"-temp-wrap.sh
       mv "$binary" ."$binary"-wrapped
