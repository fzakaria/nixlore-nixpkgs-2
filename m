From: =?utf-8?q?Martin_Povi=C5=A1er?= <povik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime-merge: support aarch64-linux
Date: Sat, 30 Jul 2022 18:58:19 +0000
Message-ID: <184024.patch.3cacac706a34@nixpkgs.nixlore.dev>
In-Reply-To: <184024@nixpkgs.nixlore.dev>
References: <184024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184024/commits/3cacac706a34b5a0f6f87edb55b52e6ee45d6f8b
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generalize the common derivation and add hashes for aarch64 binaries.
Everything seems to apply the same on the new platform.
---
 .../version-management/sublime-merge/common.nix   | 15 ++++++++-------
 .../version-management/sublime-merge/default.nix  | 10 ++++++++--
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
index 17f36ab4161b..9277b38db39a 100644
--- a/pkgs/applications/version-management/sublime-merge/common.nix
+++ b/pkgs/applications/version-management/sublime-merge/common.nix
@@ -1,4 +1,4 @@
-{ buildVersion, sha256, dev ? false }:
+{ buildVersion, hashes, dev ? false }:
 
 { fetchurl, lib, stdenv, xorg, glib, libGL, glibcLocales, gtk3, cairo, pango, libredirect, makeWrapper, wrapGAppsHook
 , pkexecPath ? "/run/wrappers/bin/pkexec"
@@ -11,12 +11,13 @@ let
   binaries = [ "sublime_merge" "crash_reporter" "git-credential-sublime" "ssh-askpass-sublime" ];
   primaryBinary = "sublime_merge";
   primaryBinaryAliases = [ "smerge" ];
-  downloadUrl = "https://download.sublimetext.com/sublime_merge_build_${buildVersion}_${arch}.tar.xz";
+  archCode = {
+    "x86_64-linux" = "x64";
+    "aarch64-linux" = "arm64";
+  }.${stdenv.hostPlatform.system};
+  downloadUrl = "https://download.sublimetext.com/sublime_merge_build_${buildVersion}_${archCode}.tar.xz";
   versionUrl = "https://www.sublimemerge.com/${if dev then "dev" else "download"}";
   versionFile = builtins.toString ./default.nix;
-  archSha256 = sha256;
-  arch = "x64";
-
   libPath = lib.makeLibraryPath [ xorg.libX11 glib gtk3 cairo pango curl ];
   redirects = [ "/usr/bin/pkexec=${pkexecPath}" "/bin/true=${coreutils}/bin/true" ];
 in let
@@ -26,7 +27,7 @@ in let
 
     src = fetchurl {
       url = downloadUrl;
-      sha256 = archSha256;
+      sha256 = hashes.${stdenv.hostPlatform.system};
     };
 
     dontStrip = true;
@@ -123,6 +124,6 @@ in stdenv.mkDerivation (rec {
     maintainers = with maintainers; [ zookatron ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
   };
 })
diff --git a/pkgs/applications/version-management/sublime-merge/default.nix b/pkgs/applications/version-management/sublime-merge/default.nix
index faf4ef773790..5351aa646f88 100644
--- a/pkgs/applications/version-management/sublime-merge/default.nix
+++ b/pkgs/applications/version-management/sublime-merge/default.nix
@@ -5,12 +5,18 @@ let
 in {
   sublime-merge = common {
     buildVersion = "2074";
-    sha256 = "REo59Lpi0fmAOp0XJa4Iln3VKxR5kRiMpz2zfqz1MQs=";
+    hashes = {
+      "x86_64-linux" = "REo59Lpi0fmAOp0XJa4Iln3VKxR5kRiMpz2zfqz1MQs=";
+      "aarch64-linux" = "04f1hcqk6mlwi59p16ndqdk459w2kpfl5qz60jqzyg4bw65h342d";
+    };
   } {};
 
   sublime-merge-dev = common {
     buildVersion = "2073";
-    sha256 = "AQ0ESdi45LHndRNJnkYS+o9L+dlRJkw3nzBfJo8FYPc=";
+    hashes = {
+      "x86_64-linux" = "AQ0ESdi45LHndRNJnkYS+o9L+dlRJkw3nzBfJo8FYPc=";
+      "aarch64-linux" = "02k9z6hjvj4q5hp96ypbpil8psl4lig8wa9nwbci8710v2hk5g4y";
+    };
     dev = true;
   } {};
 }
