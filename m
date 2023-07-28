From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] btrfs-assistant: optional snapper
Date: Fri, 28 Jul 2023 19:13:52 +0000
Message-ID: <245930.patch.7f6f891cb6d4@nixpkgs.nixlore.dev>
In-Reply-To: <245930@nixpkgs.nixlore.dev>
References: <245930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245930/commits/7f6f891cb6d47f82044c99eca62fbaccadb9439e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/btrfs-assistant/default.nix | 37 +++++++++++----------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/misc/btrfs-assistant/default.nix b/pkgs/tools/misc/btrfs-assistant/default.nix
index 4a1012dab2c6..936409c3c019 100644
--- a/pkgs/tools/misc/btrfs-assistant/default.nix
+++ b/pkgs/tools/misc/btrfs-assistant/default.nix
@@ -13,16 +13,9 @@
 , snapper
 , util-linux
 , wrapQtAppsHook
+, enableSnapper ? true
 }:
 
-let
-  runtimeDeps = lib.makeBinPath [
-    coreutils
-    snapper
-    util-linux
-  ];
-
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "btrfs-assistant";
   version = "1.8";
@@ -51,10 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   prePatch = ''
     substituteInPlace src/util/System.cpp \
-      --replace '/bin/bash' "${bash}/bin/bash"
-
-     substituteInPlace src/main.cpp \
-      --replace '/usr/bin/snapper' "${snapper}/bin/snapper"
+      --replace '/bin/bash' "${lib.getExe bash}"
+  ''
+  + lib.optionalString enableSnapper ''
+    substituteInPlace src/main.cpp \
+      --replace '/usr/bin/snapper' "${lib.getExe snapper}"
   '';
 
   postPatch = ''
@@ -66,14 +60,23 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace src/btrfs-assistant-launcher \
       --replace 'btrfs-assistant' "$out/bin/btrfs-assistant"
-
+  ''
+  + lib.optionalString enableSnapper ''
     substituteInPlace src/btrfs-assistant.conf \
-      --replace '/usr/bin/snapper' "${snapper}/bin/snapper"
+      --replace '/usr/bin/snapper' "${lib.getExe snapper}"
   '';
 
-  qtWrapperArgs = [
-    "--prefix PATH : ${runtimeDeps}"
-  ];
+  qtWrapperArgs =
+    let
+      runtimeDeps = lib.makeBinPath ([
+        coreutils
+        util-linux
+      ]
+      ++ lib.optionals enableSnapper [ snapper ]);
+    in
+    [
+      "--prefix PATH : ${runtimeDeps}"
+    ];
 
   meta = {
     description = "A GUI management tool to make managing a Btrfs filesystem easier";
