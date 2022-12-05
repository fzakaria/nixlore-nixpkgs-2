From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim wrapper fails to build for some plugins
Date: Mon, 05 Dec 2022 03:54:11 +0000
Message-ID: <189804.c1336709985@nixpkgs.nixlore.dev>
In-Reply-To: <189804@nixpkgs.nixlore.dev>
References: <189804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189804#issuecomment-1336709985
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a while looking at this, but it looks like I'm going to need to learn a whole bunch more about neovim.

My particular failure seems to be a warning issued by `vim-gitgutter`, which understandably can't find git. It passes if I set disable flag (`let g:gitgutter_enabled = 0`) while building the manifest, but I don't see a way to set that without changes to nixpkgs. However, any package that calls `echo` seems to be problematic.

I still don't know what affects the exit status, or how installing these three packages combine to make `echo` change the exit status.

Here's a reproduction:

Note that this assumes the following verbosity change patch has been applied.

```nix
{ pkgs ? import ~/src/nixpkgs {} }:

let
  # A simple "extension" that echos during load, which mimics the behavior of
  # more complex plugin issuing a warning.
  echo-on-load = pkgs.vimUtils.buildVimPluginFrom2Nix {
    pname = "echo-on-load";
    version = "0";
    src = pkgs.runCommand "echo-on-load-source" {} ''
      mkdir -p $out/plugin
      echo 'echo "a test message"' > $out/plugin/echo-on-load.vim
    '';
  };

in

pkgs.neovim.override {
  withNodeJs = true;
  configure.packages.test = with pkgs.vimPlugins; {
    start = [
      # Removing any one of the following makes the build pass.
      coc-nvim
      vim-better-whitespace
      vim-polyglot
      echo-on-load
    ];
  };
}
```

---
```diff
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 01a9cf98954..dfde843cdaf 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -98,7 +98,7 @@ let
         if ! $out/bin/nvim-wrapper \
           -u ${writeText "manifest.vim" manifestRc} \
           -i NONE -n \
-          -V1rplugins.log \
+          -Vrplugins.log \
           +UpdateRemotePlugins +quit! > outfile 2>&1; then
           cat outfile
           echo -e "\nGenerating rplugin.vim failed!"
```
