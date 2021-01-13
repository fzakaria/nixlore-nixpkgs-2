From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: add vim-closer
Date: Wed, 13 Jan 2021 00:53:54 +0000
Message-ID: <108949.c759131501@nixpkgs.nixlore.dev>
In-Reply-To: <108949@nixpkgs.nixlore.dev>
References: <108949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108949#issuecomment-759131501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sometimes I don't understand how to work with sha256 correctly.
> I've obtained my hash via
> 
> ```
> ❯ nix-prefetch-url https://github.com/rstacruz/vim-closer/commit/a504be8c7050e41b7dfc50c2362948e2cf7c5422.patch
> path is '/nix/store/q69cj0n5l7j7lcqdcj024p9s39dvwm5i-a504be8c7050e41b7dfc50c2362948e2cf7c5422.patch'
> 0ni9mg86fdpa8pk4x80m5k48bm1hwpazrg644239q28vwplk2qf9
> ```
> 
> put it into derivation definition and then `nix-build -A vimPlugins.vim-closer .` executed correctly.

That does not work because the patch is normalized and edited before being put in the nix store and because we have no input aware fetchers nothing fails on your end. This is the exact reason why I want input aware fetchers and not content addressable ones.
