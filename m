From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimUtils.buildVimPlugin: set meta.platforms
Date: Fri, 23 Dec 2022 17:37:05 +0000
Message-ID: <207440.patch.bb350e4a1778@nixpkgs.nixlore.dev>
In-Reply-To: <207440@nixpkgs.nixlore.dev>
References: <207440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207440/commits/bb350e4a177880b588d990074be5561026483592
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/build-vim-plugin.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
index 66234c2c198e..42eacb29ca5e 100644
--- a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
@@ -25,6 +25,7 @@ rec {
     postInstall ? "",
     path ? ".",
     addonInfo ? null,
+    meta ? { },
     ...
   }:
     let drv = stdenv.mkDerivation (attrs // {
@@ -41,6 +42,10 @@ rec {
 
         runHook postInstall
       '';
+
+      meta = {
+        platforms = lib.platforms.all;
+      } // meta;
     });
     in addRtp (toVimPlugin drv);
 
