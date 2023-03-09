From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim plugins missing help docs
Date: Thu, 09 Mar 2023 23:06:07 +0000
Message-ID: <220199.c1462947433@nixpkgs.nixlore.dev>
In-Reply-To: <220199@nixpkgs.nixlore.dev>
References: <220199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220199#issuecomment-1462947433
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vim-nix` and `cmp-buffer` do not have documentation, so there is no issue there.

However, `nvim-cmp` should have it, but it doesn't.

I looked at other plugins using luarocks packages and noticed that there are 3 that are missing `doc` in their rockspec:

- `nvim-cmp` https://github.com/hrsh7th/nvim-cmp/pull/1481
- `rest-nvim` https://github.com/rest-nvim/rest.nvim/pull/187
- `lush-nvim` https://github.com/rktjmp/lush.nvim/pull/121

However, this does not fully solve the issue since on the `nixpkgs` side the documentation tags are still missing.

For instance, `gitsigns-nvim` has a correct rockspec which includes the `doc` folder, but the documentation tags are still not generated:

```
nix log /nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16
Sourcing luarocks-move-data-hook.sh
Using luarocksMoveDataHook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing vim-gen-doc-hook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
unpacking sources
unpacking source archive /nix/store/rwbjb64n0vakl76bi7viicqsxb8ls5g5-source
source root is source
patching sources
configuring
building
installing

gitsigns.nvim scm-1 depends on lua 5.1 (5.1-1 provided by VM)
No existing manifest. Attempting to rebuild...
gitsigns.nvim scm-1 is now installed in /nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16 (license: MIT/X11)

post-installation fixup
Executing vimPluginGenTags
No docs available for /nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16/.
Finished executing vimPluginInstallPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16
checking for references to /build/ in /nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16...
patching script interpreter paths in /nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16
luarocksMoveDataHook
Executing luarocksMoveDataHook
'/nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16/gitsigns.nvim-2023-02-16-rocks/gitsigns.nvim/scm-1/./doc' -> '/nix>
'/nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16/gitsigns.nvim-2023-02-16-rocks/gitsigns.nvim/scm-1/./doc/gitsigns.>
'/nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16/gitsigns.nvim-2023-02-16-rocks/gitsigns.nvim/scm-1/./gitsigns.nvim>
'/nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16/gitsigns.nvim-2023-02-16-rocks/gitsigns.nvim/scm-1/./rock_manifest>
Finished executing luarocksMoveDataHook
vimCommandCheckHook
Executing vimCommandCheckHook
neovimRequireCheckHook
Executing neovimRequireCheckHook
```

The relevant error is here:
```
Executing vimPluginGenTags
No docs available for /nix/store/vs8c7inwsrj282i4rq1jzxn2h90w3zq7-luascm.1-gitsigns.nvim-2023-02-16/.
```

It seems that `vimPluginGenTags` looks for $out/doc, but at the moment it is run in a luarocks plugin, the structure is as follows:
```
dr-xr-xr-x    - root  1 Jan  1970 ├── gitsigns.nvim-2023-02-16-rocks
dr-xr-xr-x    - root  1 Jan  1970 │  ├── gitsigns.nvim
dr-xr-xr-x    - root  1 Jan  1970 │  │  └── scm-1
dr-xr-xr-x    - root  1 Jan  1970 │  │     ├── doc
.r--r--r--  49k root  1 Jan  1970 │  │     │  └── gitsigns.txt
.r--r--r--  715 root  1 Jan  1970 │  │     ├── gitsigns.nvim-scm-1.rockspec
.r--r--r-- 2.3k root  1 Jan  1970 │  │     └── rock_manifest
.r--r--r-- 4.6k root  1 Jan  1970 │  └── manifest
dr-xr-xr-x    - root  1 Jan  1970 └── lua
...
```

Seems that `luarocksMoveDataHook` should happen before `vimPluginGenTags` but the former is in `preDist` and the latter is in `preFixup`. 

Alternatively, looking at https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/vim-gen-doc-hook.sh, maybe we could override the `rtpPath` substitution so that it points to inside the rocks.
