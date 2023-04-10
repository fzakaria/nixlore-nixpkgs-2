From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.3 -> 0.9.0
Date: Mon, 10 Apr 2023 11:52:09 +0000
Message-ID: <225152.c1501729874@nixpkgs.nixlore.dev>
In-Reply-To: <225152@nixpkgs.nixlore.dev>
References: <225152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225152#issuecomment-1501729874
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thats strange `nixpkgs-review pr 225152` doesn't work. how did you build it @aorith

Probably not in the proper and intended way, I'm new to all this:

1. Cloned nixpkgs in unstable: `git clone --depth 1 --branch nixpkgs-unstable https://github.com/NixOS/nixpkgs.git`, (got: https://github.com/NixOS/nixpkgs/tree/da0b0bc6a5d699a8a9ffbf9e1b19e8642307062a)
2. Got the PR diff and applied it: `wget https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/225152.diff` && `git apply 225152.diff`
3. I didn't build it directly, but using a flake that wraps my neovim config (https://github.com/aorith/neovim-flake), changed it to use the pkgs from my local nixpkgs repo:

```diff
diff --git a/flake.nix b/flake.nix
index 8d04cfe..61e1841 100644
--- a/flake.nix
+++ b/flake.nix
@@ -2,7 +2,8 @@
   description = "Aorith's neovim flake";

   inputs = {
-    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
+    #nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
+    nixpkgs.url = "/Users/aorith/githome/nixpkgs";
     #nixpkgs.url = "github:NixOS/nixpkgs/?rev=e3652e0735fbec227f342712f180f4f21f0594f2";

     flake-utils.url = "github:numtide/flake-utils";
diff --git a/packages/neovim/default.nix b/packages/neovim/default.nix
index eeb21c4..744f66f 100644
--- a/packages/neovim/default.nix
+++ b/packages/neovim/default.nix
@@ -4,8 +4,8 @@
   inputs,
 }: let
   # Choose a base nvim package to override
-  #neovimPackage = pkgs.neovim-unwrapped;
-  neovimPackage = inputs.neovim.packages.${pkgs.system}.neovim;
+  neovimPackage = pkgs.neovim-unwrapped;
+  #neovimPackage = inputs.neovim.packages.${pkgs.system}.neovim;

   # https://github.com/NixOS/nixpkgs/blob/b4d8662c4a479b7641d28fe866b018adf8d8f2e1/pkgs/applications/editors/neovim/utils.nix
   neovimConfig = pkgs.neovimUtils.makeNeovimConfig {
```

4. executed `nix build` and went ok
5. executed `nix run` and tested it a bit and then pasted the output of `--version` here


I just tested it again like this:

```
/tmp ❯ export NIXPKGS=~/githome/nixpkgs
/tmp ❯ nix-build $NIXPKGS -A neovim
this derivation will be built:
  /nix/store/wcaxpqg2snr86scr6bqf1f37k4ywqgyh-neovim-0.9.0.drv
building '/nix/store/wcaxpqg2snr86scr6bqf1f37k4ywqgyh-neovim-0.9.0.drv'...
Generating remote plugin manifest
/nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0
/tmp ❯ ./result/bin/nvim --version
NVIM v0.9.0
Build type: Release
LuaJIT 2.1.0-beta3

   system vimrc file: "$VIM/sysinit.vim"
  fall-back for $VIM: "
/nix/store/fgjf4f0lvrwi6xvbyb10wfph2msai0q1-neovim-unwrapped-0.9.0/share/nvim
"

Run :checkhealth for more info

/tmp ❯ uname -vp
Darwin Kernel Version 22.3.0: Mon Jan 30 20:39:35 PST 2023; root:xnu-8792.81.3~2/RELEASE_ARM64_T8103 arm
/tmp ❯
```

Sorry for the noise, I'll check `nixpkgs-review`.

EDIT:

After running `nixpkgs-review` in M1:

```
2 packages marked as broken and skipped:
vimPlugins.stylish-nvim vimPlugins.vim-xkbswitch

4 packages failed to build:
gnvim lua54Packages.sqlite nvimpager vimPlugins.openscad-nvim
```

x86_64-linux:

```
3 packages failed to build:
lua54Packages.sqlite nvimpager vimPlugins.coc-imselect
```
