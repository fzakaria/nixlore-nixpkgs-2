From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] neovim-unwrapped: add bashNonInteractive for the less.sh shebang
Date: Sun, 13 Dec 2026 20:29:26 +0000
Message-ID: <602004.patch.3c6eb45a015a@nixpkgs.nixlore.dev>
In-Reply-To: <602004@nixpkgs.nixlore.dev>
References: <602004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004/commits/3c6eb45a015a246d91b9b50094da1412b30d009d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 7129b9c375e2..649cd56449b6 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchFromGitHub,
   cmake,
   gettext,
@@ -152,6 +153,7 @@ stdenv.mkDerivation (
         );
 
     buildInputs = [
+      bashNonInteractive # Shebang of share/nvim/runtime/scripts/less.sh
       libuv
       # This is actually a c library, hence it's not included in neovimLuaEnv,
       # see:
