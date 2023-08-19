From: "Jiuyang Liu" <liu@jiuyang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] use auto patch elf for jetbrain products
Date: Sat, 19 Aug 2023 10:51:37 +0000
Message-ID: <250167.patch.c93f54f4f939@nixpkgs.nixlore.dev>
In-Reply-To: <250167@nixpkgs.nixlore.dev>
References: <250167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250167/commits/c93f54f4f93983a9ac992b1ec2a92d2a76568756
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/linux.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/linux.nix b/pkgs/applications/editors/jetbrains/linux.nix
index 2aa3d25098c8..cbb7ca450202 100644
--- a/pkgs/applications/editors/jetbrains/linux.nix
+++ b/pkgs/applications/editors/jetbrains/linux.nix
@@ -2,7 +2,7 @@
 , lib
 , makeDesktopItem
 , makeWrapper
-, patchelf
+, autoPatchelfHook
 , writeText
 , coreutils
 , gnugrep
@@ -13,6 +13,7 @@
 , libnotify
 , e2fsprogs
 , python3
+, glib
 , vmopts ? null
 }:
 
@@ -55,20 +56,15 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
 
   vmoptsFile = lib.optionalString (vmopts != null) (writeText vmoptsName vmopts);
 
-  nativeBuildInputs = [ makeWrapper patchelf unzip ];
+  nativeBuildInputs = [ makeWrapper autoPatchelfHook unzip ];
+
+  buildInputs = [ glib ];
 
   postPatch = ''
     rm -rf jbr
     # When using the IDE as a remote backend using gateway, it expects the jbr directory to contain the jdk
     ln -s ${jdk.home} jbr
 
-    interpreter=$(echo ${stdenv.cc.libc}/lib/ld-linux*.so.2)
-    if [[ "${stdenv.hostPlatform.system}" == "x86_64-linux" && -e bin/fsnotifier64 ]]; then
-      patchelf --set-interpreter "$interpreter" bin/fsnotifier64
-    else
-      patchelf --set-interpreter "$interpreter" bin/fsnotifier
-    fi
-
     if [ -d "plugins/remote-dev-server" ]; then
       patch -p1 < ${./JetbrainsRemoteDev.patch}
     fi
