From: "ners" <50560955+ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add missing QtSvg dependency
Date: Wed, 25 Aug 2021 16:42:41 +0000
Message-ID: <135683.patch.b3687c4c2c69@nixpkgs.nixlore.dev>
In-Reply-To: <135683@nixpkgs.nixlore.dev>
References: <135683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135683/commits/b3687c4c2c692f1e46fba2ba59d6b55b56eea74d
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/neovim-qt.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/neovim-qt.nix b/pkgs/applications/editors/neovim/neovim-qt.nix
index 0a4d17d997b5..926d75b8f6bb 100644
--- a/pkgs/applications/editors/neovim/neovim-qt.nix
+++ b/pkgs/applications/editors/neovim/neovim-qt.nix
@@ -19,7 +19,8 @@ mkDerivation rec {
 
   buildInputs = [
     neovim.unwrapped # only used to generate help tags at build time
-    qtbase
+    qt5.qtbase
+    qt5.qtsvg
   ] ++ (with python3Packages; [
     jinja2 python msgpack
   ]);
