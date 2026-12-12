From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hercules: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:05:57 +0000
Message-ID: <601513.patch.24fccdf7d6e5@nixpkgs.nixlore.dev>
In-Reply-To: <601513@nixpkgs.nixlore.dev>
References: <601513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601513/commits/24fccdf7d6e598e0a8b4e5c6f77a3d4067b154cb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hercules/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hercules/package.nix b/pkgs/by-name/he/hercules/package.nix
index b203900abb0a..900cbdb716a5 100644
--- a/pkgs/by-name/he/hercules/package.nix
+++ b/pkgs/by-name/he/hercules/package.nix
@@ -9,6 +9,7 @@
   bzip2,
   enableRexx ? stdenv.hostPlatform.isLinux,
   regina,
+  bashNonInteractive,
 }:
 let
   herculesCpu = if stdenv.hostPlatform.isx86 then "x86" else stdenv.hostPlatform.qemuArch;
@@ -121,12 +122,16 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs _dynamic_version
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ libtool ];
   buildInputs = [
-    (lib.getOutput "lib" libtool)
+    libtool # ltdl.h, propagates the lib output
     zlib
     bzip2
     extpkgs
+    bashNonInteractive # Shebang of dasdlist
   ]
   ++ lib.optionals enableRexx [
     regina
