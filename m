From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] steam: Remove LD_LIBRARY_PATH
Date: Wed, 02 Feb 2022 22:26:17 +0000
Message-ID: <157907.patch.54f6cb22ccff@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907/commits/54f6cb22ccff46d6d353c5e4fd55546c02503f4b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index e44519a04046..572135fabcaf 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -16,6 +16,7 @@ args @ {
 , unshareUts ? true
 , unshareCgroup ? true
 , dieWithParent ? true
+, extraLdConf ? ""
 , ...
 }:
 
@@ -26,6 +27,7 @@ let
   env = buildFHSEnv (removeAttrs args [
     "runScript" "extraInstallCommands" "meta" "passthru" "extraBwrapArgs" "dieWithParent"
     "unshareUser" "unshareCgroup" "unshareUts" "unshareNet" "unsharePid" "unshareIpc"
+    "extraLdConf"
   ]);
 
   etcBindFlags = let
@@ -78,6 +80,8 @@ let
   # issues running some binary with LD_LIBRARY_PATH
   createLdConfCache = ''
     cat > /etc/ld.so.conf <<EOF
+    /run/opengl-driver/lib
+    /run/opengl-driver-32/lib
     /lib
     /lib/x86_64-linux-gnu
     /lib64
@@ -88,6 +92,7 @@ let
     /lib32
     /usr/lib/i386-linux-gnu
     /usr/lib32
+  '' + extraLdConf + ''
     EOF
     ldconfig &> /dev/null
   '';
