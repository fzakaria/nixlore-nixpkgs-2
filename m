From: "lobre" <lobre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: split helptag generation into a hook
Date: Sun, 12 Sep 2021 13:11:29 +0000
Message-ID: <136601.c917633783@nixpkgs.nixlore.dev>
In-Reply-To: <136601@nixpkgs.nixlore.dev>
References: <136601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136601#issuecomment-917633783
X-GitHub-Login: lobre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that seem to fail on master already (so not this PR's fault).

@teto, are you sure `vimPlugins.telescope-fzy-native-nvim` was already failing on `master`? It feels to me that this PR broke it.

Because when building it, two symbolic links are created during the `preFixup` phase to hook up the `fzy-lua-native` submodule.

https://github.com/NixOS/nixpkgs/blob/93a56230db31337f2bfdeb4f68544a3b59c22859/pkgs/misc/vim-plugins/overrides.nix#L551

After your refactoring, the recursive `cp` is now done twice.

As before here:

https://github.com/NixOS/nixpkgs/blob/93a56230db31337f2bfdeb4f68544a3b59c22859/pkgs/misc/vim-plugins/build-vim-plugin.nix#L37

And now during `vimPluginGenTags` as well.

https://github.com/NixOS/nixpkgs/blob/93a56230db31337f2bfdeb4f68544a3b59c22859/pkgs/misc/vim-plugins/vim-gen-doc-hook.sh#L10

I am not sure exactly what `preFixupHooks` is doing, but it feels to me that for the second `cp` in `vimPluginGenTags`, the `preFixup` phase of `vimPlugins.telescope-fzy-native-nvim` has already been executed and the symbolic links already exist.

https://github.com/NixOS/nixpkgs/blob/0d40f713be2d567f12cebd09f1965c30b1feea00/pkgs/misc/vim-plugins/vim-gen-doc-hook.sh#L30

And `cp -r` is not very gentle with symbolic links apparently. Here is the output of the build on my machine:

```
Executing vimPluginGenTags
cp: cannot overwrite non-directory '/nix/store/4lzcxvirpg92wfrc4v4lw9llkimn9s86-vimplugin-telescope-fzy-native.nvim-2021-04-08/share/vim-plugins/telescope-fzy-native.nvim/./deps/fzy-lua-native/lua' with directory './deps/fzy-lua-native/lua'
cp: cannot overwrite non-directory '/nix/store/4lzcxvirpg92wfrc4v4lw9llkimn9s86-vimplugin-telescope-fzy-native.nvim-2021-04-08/share/vim-plugins/telescope-fzy-native.nvim/./deps/fzy-lua-native/static' with directory './deps/fzy-lua-native/static'
```

Thanks for your help.
