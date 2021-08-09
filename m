From: "Piero Maddaleni" <pieromaddaleni03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nodejs-16_x: bumped to version 16.6.1
Date: Mon, 09 Aug 2021 03:20:38 +0000
Message-ID: <133214.patch.bd24757983b7@nixpkgs.nixlore.dev>
In-Reply-To: <133214@nixpkgs.nixlore.dev>
References: <133214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133214/commits/bd24757983b73610d661a0a1eb37be555a598589
X-GitHub-Login: piemadd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May or may not be required for discord.js, we will never know.
> Was originally required, but later only 16.6.1, still updated version to be updated.
---
 pkgs/development/web/nodejs/v16.nix | 20 +++-----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/web/nodejs/v16.nix b/pkgs/development/web/nodejs/v16.nix
index 23b6867e8282..e1503d58c374 100644
--- a/pkgs/development/web/nodejs/v16.nix
+++ b/pkgs/development/web/nodejs/v16.nix
@@ -1,4 +1,4 @@
-{ callPackage, openssl, python3, fetchpatch, enableNpm ? true }:
+{ callPackage, openssl, python3, enableNpm ? true }:
 
 let
   buildNodejs = callPackage ./nodejs.nix {
@@ -8,20 +8,6 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "16.5.0";
-    sha256 = "16dapj5pm2y1m3ldrjjlz8rq9axk85nn316iz02nk6qjs66y6drz";
-    patches = [
-      # Fix CVE-2021-22930 https://github.com/nodejs/node/pull/39423.
-      # It should be fixed by Node.js 16.6.0, but currently it fails to build on Darwin
-      (fetchpatch {
-        url = "https://github.com/nodejs/node/commit/9d950a0956bf2c3dd87bacb56807f37e16a91db4.patch";
-        sha256 = "1narhk5dqdkbndh9hg0dn5ghhgrd6gsamjqszpivmp33nl5hgsx3";
-      })
-      # Brings Node version to 16.6.1 which may or may not be needed for Discord.js v13
-      # (Originally was, now isn't? Confusing, but should still be updated regardless)       
-      (fetchpatch {
-        url = "https://github.com/nodejs/node/commit/3d53ff8ff0e721f908d8aff7a3709bc6dbb07ebb.patch";
-        sha256 = "0mz5wfhf2k1qf3d57h4r8b30izhyg93g5m9c8rljlzy6ih2ymcbr";
-      })
-    ];
+    version = "16.6.1";
+    sha256 = "0mz5wfhf2k1qf3d57h4r8b30izhyg93g5m9c8rljlzy6ih2ymcbr";
   }
