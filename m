From: "ksalman" <ksalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim plugins missing help docs
Date: Wed, 08 Mar 2023 19:29:30 +0000
Message-ID: <220199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220199
X-GitHub-Login: ksalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When Neovim and associated vim plugins are installed, the help docs for some of the plugins is missing

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Neovim and plugins 
```
{pkgs, ...}:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    plugins = with pkgs.vimPlugins; [
      fzf-checkout-vim
      vim-nix
      telescope-nvim
      cmp-buffer
      nvim-cmp
      fzf-vim
    ];
  };
}
```
2. Run Neovim and try to pull up help for the listed plugins. Help is missing when trying to pull them up using `:help` for these plugins
```
vim-nix
cmp-buffer
nvim-cmp
```

### Expected behavior
Help is available for all the plugins.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
 I have verified that the plugins are loaded using `:scriptnames` command
```
:scriptnames
  1: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/ftplugin.vim
  2: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/indent.vim
  3: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/filetype.lua
  4: /nix/store/6dnjpcxq3qfg6a16ypbxv11318imd350-vimplugin-vim-nix-2022-04-25/ftdetect/nix.vim
  5: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/filetype.vim
  6: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/syntax/syntax.vim
  7: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/syntax/synload.vim
  8: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/gzip.vim
  9: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/health.vim
 10: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/matchit.vim
 11: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/pack/dist/opt/matchit/plugin/matchit.vim
 12: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/matchparen.vim
 13: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/netrwPlugin.vim
 14: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/rplugin.vim
 15: /nix/store/zmzlhp31jia9w3l75f93adxr3qlywym2-neovim-0.8.3/rplugin.vim
 16: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/shada.vim
 17: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/spellfile.vim
 18: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/tarPlugin.vim
 19: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/tohtml.vim
 20: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/tutor.vim
 21: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/zipPlugin.vim
 22: /nix/store/fapwxyq30i898yk8ils6vc29c282qd14-neovim-unwrapped-0.8.3/share/nvim/runtime/plugin/man.lua
 23: /nix/store/ln25mbgij7x4jd7m85xsfmgsbaf81gya-vimplugin-fzf-0.38.0/plugin/fzf.vim
 24: /nix/store/kv5yxb8g0i3zswijym4fgn23dq8qc10v-vimplugin-fzf-checkout.vim-2022-12-27/plugin/fzf_checkout.vim
 25: /nix/store/grndk3wsjj482dwa4hvfwxi9hv763f6n-vimplugin-fzf.vim-2023-01-27/plugin/fzf.vim
 26: /nix/store/7p53y4ilj0sb71gmhgcwz54vrlxaz1zi-luascm.1-nvim-cmp-2023-02-18/plugin/cmp.lua
 27: /nix/store/kd2zgnl4bxyl1jhwasmavbvblkfyrh2j-luascm.1-plenary.nvim-2023-02-19/plugin/plenary.vim
 28: /nix/store/1c1flp3awriw2819gmw57nw1mdq49y8n-vimplugin-telescope.nvim-2023-02-20/plugin/telescope.lua
 29: /nix/store/6dnjpcxq3qfg6a16ypbxv11318imd350-vimplugin-vim-nix-2022-04-25/plugin/nix.vim
 30: /nix/store/r9w7j80a1jakl6ilwrx7nlmpkl3g5y89-vimplugin-cmp-buffer-2022-08-10/after/plugin/cmp_buffer.lua
```

### Notify maintainers

@figsoda 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-156-generic, Ubuntu, 18.04.6 LTS (Bionic Beaver), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(ksalman): `"home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220199
