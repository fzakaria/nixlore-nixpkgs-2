From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvim-treesitter: declarative install of parsers causes errors
Date: Mon, 05 Sep 2022 11:12:31 +0000
Message-ID: <189838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189838
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I install my treesitter parsers declaratively, e.g. as in https://nixos.wiki/wiki/Tree_sitters with `nvim-treesitter.withPlugins`, starting neovim spawns the following error:
```
               Error detected while processing /home/nick/.config/nvim/init.vim:                                               
line  136:                                                                                                                     
Parser dir ' /nix/store/zr7p6wy4v4nwigi8ryx8cqhmyf2i1wq3-vim-pack-dir/pack/myNeovimPackages/start/nvim-treesitter/parser ' shou
ld be read/write (see README on how to configure an alternative install location) /nix/store/zr7p6wy4v4nwigi8ryx8cqhmyf2i1wq3-v
im-pack-dir/pack/myNeovimPackages/start/nvim-treesitter/parser ' 
```
### Expected behavior
No errors

### Additional context
I think this was changed recently upstream in nvim-treesitter. Indeed, the README now stipulates that the parser directory must be RW (although I'm not really sure why, so long as one doesn't use the `:TSInstall/Update/Remove` stuff). Not sure if this error is merely cosmetic or functional (I don't know how to test if treesitter is working properly).

### Notify maintainers

@teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.11 (Raccoon), 22.11.20220901.2da64a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189838
