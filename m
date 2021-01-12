From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: add vim-closer
Date: Tue, 12 Jan 2021 12:23:23 +0000
Message-ID: <108949.c758621934@nixpkgs.nixlore.dev>
In-Reply-To: <108949@nixpkgs.nixlore.dev>
References: <108949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108949#issuecomment-758621934
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> hash mismatch in fixed-output derivation '/nix/store/1jmj0qzwai9prjrm0hg6cvqad58caa65-a504be8c7050e41b7dfc50c2362948e2cf7c5422.patch':
>   wanted: sha256:0ni9mg86fdpa8pk4x80m5k48bm1hwpazrg644239q28vwplk2qf9
>   got:    sha256:065q30d913fm3pc7r5y53wmnb7q7bhv21qxavm65bkb91242d409
> cannot build derivation '/nix/store/j0fh8ykvja3ik6cnf0q3n2wkszh3zwfb-vimplugin-vim-closer-2020-10-24.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/srr39xzn69w98zniwcam584h4ck1qzar-env.drv': 1 dependencies couldn't be built
> ```

Sometimes I don't understand how to work with sha256 correctly.
I've obtained my hash via
```
❯ nix-prefetch-url https://github.com/rstacruz/vim-closer/commit/a504be8c7050e41b7dfc50c2362948e2cf7c5422.patch
path is '/nix/store/q69cj0n5l7j7lcqdcj024p9s39dvwm5i-a504be8c7050e41b7dfc50c2362948e2cf7c5422.patch'
0ni9mg86fdpa8pk4x80m5k48bm1hwpazrg644239q28vwplk2qf9
```

put it into derivation definition and then `nix-build -A vimPlugins.vim-closer .` executed correctly.
