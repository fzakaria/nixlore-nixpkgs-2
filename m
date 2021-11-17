From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blueballs-neovim: init at 2021-09-09
Date: Wed, 17 Nov 2021 02:51:12 +0000
Message-ID: <145640.c971126083@nixpkgs.nixlore.dev>
In-Reply-To: <145640@nixpkgs.nixlore.dev>
References: <145640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145640#issuecomment-971126083
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vimPlugins.vim-colorschemes` has a hash mismatch:
```
$ nix-build -A vimPlugins.vim-colorschemes
these derivations will be built:
  /nix/store/8zbi9n0j6bn8xs5j2qq3did1h26v8qin-source.drv
  /nix/store/3ylw7v7xixxd0rl319p96k0fr6qmjhcn-vimplugin-vim-colorschemes-2020-05-15.drv
building '/nix/store/8zbi9n0j6bn8xs5j2qq3did1h26v8qin-source.drv'...

trying https://github.com/flazz/vim-colorschemes/archive/fd8f122cef604330c96a6a6e434682dbdfb878c9.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   164  100   164    0     0    560      0 --:--:-- --:--:-- --:--:--   559
100 1216k    0 1216k    0     0  1073k      0 --:--:--  0:00:01 --:--:-- 1073k
unpacking source archive /build/fd8f122cef604330c96a6a6e434682dbdfb878c9.tar.gz
hash mismatch in fixed-output derivation '/nix/store/2r0hrjgnhb8nyf5zh0gn8xwyqxazrg9f-source':
  wanted: sha256:0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5
  got:    sha256:1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416
cannot build derivation '/nix/store/3ylw7v7xixxd0rl319p96k0fr6qmjhcn-vimplugin-vim-colorschemes-2020-05-15.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3ylw7v7xixxd0rl319p96k0fr6qmjhcn-vimplugin-vim-colorschemes-2020-05-15.drv' failed
```
In fact it looks like `sha256` was changed without changing `rev`: https://github.com/NixOS/nixpkgs/commit/af115051b8cb#diff-b7a49d194ede1147f14a19a5be0875f0a7d9807db98d49602ec270e5ae44395cR7129
Any idea why that could be?
