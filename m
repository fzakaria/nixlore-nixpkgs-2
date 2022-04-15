From: "kat witch" <kat@kittywit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcap: Cross-compilation fix
Date: Fri, 15 Apr 2022 01:25:43 +0000
Message-ID: <168734.patch.0cf1b9ecf0a5@nixpkgs.nixlore.dev>
In-Reply-To: <168734@nixpkgs.nixlore.dev>
References: <168734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168734/commits/0cf1b9ecf0a52841ad5382099e9470d99bc0cc65
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libcap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/libcap/default.nix b/pkgs/os-specific/linux/libcap/default.nix
index 750e26313cfe..d52d6b5e26e4 100644
--- a/pkgs/os-specific/linux/libcap/default.nix
+++ b/pkgs/os-specific/linux/libcap/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     "PAM_CAP=${if usePam then "yes" else "no"}"
     "BUILD_CC=$(CC_FOR_BUILD)"
     "CC:=$(CC)"
+  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
   ] ++ lib.optional isStatic "SHARED=no";
 
   postPatch = ''
