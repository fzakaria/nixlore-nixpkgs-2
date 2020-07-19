From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [vim-plug] `git` executable not found.
Date: Sun, 19 Jul 2020 11:30:04 +0000
Message-ID: <93468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93468
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I was trying to convert my Neovim config to nix, and I hit a wall in the form of this error:

```
building '/nix/store/8ar1argp0h6k3whbd241xq5xanx35d4f-neovim-0.4.3.drv'...
Generating remote plugin manifest
[vim-plug] `git` executable not found. Most commands will not be available. To suppress this message, prepend `silent!` to `call plug#begin(...)`.
[coc.nvim] creating data directory: /homeless-shelter/.config/coc
Error detected while processing function coc#rpc#start_server[13]..coc#util#get_data_home:
line   16:
E739: Cannot create directory /homeless-shelter: permission denied
```

**To Reproduce**
```nix
        plug.plugins = with unstable.vimPlugins; [
          awesome-vim-colorschemes
          fugitive
          typescript-vim
          undotree
          nerdtree
          vimwiki
          fzf-vim
          editorconfig-vim
          vim-devicons
          goyo-vim
          limelight-vim
          lightline-vim
          vim-nix

          coc-nvim
          coc-tsserver
          coc-tabnine
          coc-json
          coc-jest
          coc-prettier
          coc-html
          coc-eslint
          coc-emmet
          coc-css
          coc-yaml
          coc-highlight
          coc-snippets
        ];
```

Note: I definitely have git installed.

**Expected behavior**
It should just set up vim-plug with the list of plugins I have installed

**Screenshots**
![image](https://user-images.githubusercontent.com/22327045/87873683-73f93280-c9bb-11ea-96cb-9e9eb56ae012.png)

**Metadata**
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wqfv04xz2rpl2326ijghn1f2qgiyplb4-bash-interactive-4.4-p23-dev
copying path '/nix/store/wqfv04xz2rpl2326ijghn1f2qgiyplb4-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.48, NixOS, 20.03.2351.f8248ab6d9e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2351.f8248ab6d9e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93468
