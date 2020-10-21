From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] renaiming to wrapNeovimUnstable
Date: Wed, 21 Oct 2020 17:44:28 +0000
Message-ID: <101265.patch.a61b30b409b6@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265/commits/a61b30b409b6f7f676de091f285469d731e9fb7f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix | 4 ++--
 pkgs/top-level/all-packages.nix            | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 81a8a1bff164..295c7d2ee8c2 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -7,7 +7,7 @@
 , pythonPackages
 , python3Packages
 , writeText
-, wrapNeovim2
+, wrapNeovimUnstable
 }:
 let
   # returns everything needed for the caller to wrap its own neovim:
@@ -157,7 +157,7 @@ let
         inherit configure;
       };
     in
-    wrapNeovim2 neovim (res // {
+    wrapNeovimUnstable neovim (res // {
       wrapperArgs = res.wrapperArgs
       ++ [
         "--add-flags" "-u ${writeText "init.vim" res.neovimRcContent}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53296c3e420e..141f7aef958c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23912,7 +23912,7 @@ in
 
   vimpc = callPackage ../applications/audio/vimpc { };
 
-  wrapNeovim2 = callPackage ../applications/editors/neovim/wrapper.nix { };
+  wrapNeovimUnstable = callPackage ../applications/editors/neovim/wrapper.nix { };
   wrapNeovim = neovimUtils.legacyWrapper;
   neovim-unwrapped = callPackage ../applications/editors/neovim {
     lua =
