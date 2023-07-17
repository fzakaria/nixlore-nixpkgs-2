From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-qt: fix desktop icon passthrough
Date: Mon, 17 Jul 2023 12:57:02 +0000
Message-ID: <243971.patch.1c52dbd0f1a4@nixpkgs.nixlore.dev>
In-Reply-To: <243971@nixpkgs.nixlore.dev>
References: <243971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243971/commits/1c52dbd0f1a46f6a0eec88f2d54f746ee90aa020
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/qt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
index 1da7e7e966e3..728c364d4006 100644
--- a/pkgs/applications/editors/neovim/qt.nix
+++ b/pkgs/applications/editors/neovim/qt.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
     # link .desktop file
     mkdir -p $out/share/pixmaps
     ln -s ${unwrapped}/share/applications $out/share/applications
-    ln -s ${unwrapped}/share/pixmaps/nvim-qt.png $out/share/pixmaps/nvim-qt.png
+    ln -s ${unwrapped}/share/icons $out/share/icons
   '';
 
   preferLocalBuild = true;
