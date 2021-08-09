From: "Piero Maddaleni" <pieromaddaleni03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nodejs-16_x: add patch for 16.6.1
Date: Mon, 09 Aug 2021 03:20:36 +0000
Message-ID: <133214.patch.69b16b70cac4@nixpkgs.nixlore.dev>
In-Reply-To: <133214@nixpkgs.nixlore.dev>
References: <133214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133214/commits/69b16b70cac4fab58fa2e408a5bde08aceb81eda
X-GitHub-Login: piemadd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fallback config if building right to 16.6.1 doesn't work.
---
 pkgs/development/web/nodejs/v16.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/web/nodejs/v16.nix b/pkgs/development/web/nodejs/v16.nix
index 494edc1e997b..8d3e3f1324a0 100644
--- a/pkgs/development/web/nodejs/v16.nix
+++ b/pkgs/development/web/nodejs/v16.nix
@@ -16,6 +16,12 @@ in
       (fetchpatch {
         url = "https://github.com/nodejs/node/commit/9d950a0956bf2c3dd87bacb56807f37e16a91db4.patch";
         sha256 = "1narhk5dqdkbndh9hg0dn5ghhgrd6gsamjqszpivmp33nl5hgsx3";
+      }), 
+      # Brings Node version to 16.6.1 which may or may not be needed for Discord.js v13
+      # (Originally was, now isn't? Confusing, but should still be updated regardless)       
+      (fetchpatch {
+        url = "https://github.com/nodejs/node/commit/3d53ff8ff0e721f908d8aff7a3709bc6dbb07ebb.patch";
+        sha256 = "0mz5wfhf2k1qf3d57h4r8b30izhyg93g5m9c8rljlzy6ih2ymcbr";
       })
     ];
   }
