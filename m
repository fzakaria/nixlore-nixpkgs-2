From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [21.05] Staging next
Date: Mon, 14 Jun 2021 06:19:10 +0000
Message-ID: <126251.rc650673019@nixpkgs.nixlore.dev>
In-Reply-To: <126251.patch.7f0f0b2807a7@nixpkgs.nixlore.dev>
References: <126251@nixpkgs.nixlore.dev> <126251.patch.7f0f0b2807a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126251#discussion_r650673019
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/tools.nix b/pkgs/development/libraries/sqlite/tools.nix
> @@ -4,11 +4,11 @@ let
> [...]
>      inherit pname;
> -    version = "3.35.2";
> +    version = "3.35.5";
>  
>      src = assert version == sqlite.version; fetchurl {
>        url = "https://sqlite.org/2021/sqlite-src-${archiveVersion version}.zip";
> -      sha256 = "00w7qggrdxpcrs4rfpqkjhcghi8pcx6zzjim9wlz6vsrxlr9dwva";
> +      sha256 = "9StypcMZw+UW7XqS4SMTmm6Hrwii3EPXdXck9hMubbA=";

```
nix-repl> :b sqlite-analyzer
hash mismatch in fixed-output derivation '/nix/store/q4z3cxqpvs9y98hkj9p1d9ggznwnwrzz-sqlite-src-3350500.zip':
  wanted: sha256:1c3d5q9zc93pfpbl7p5212pqfvls2ciy34ksxlbfbhqrqfjp4azm
  got:    sha256:049vdpk50sba786345ibmlxnkzk5zp4xj859658ancswb6jyrgpl
cannot build derivation '/nix/store/kwn8inpam22864hlip5b8cjjdv642md2-sqlite-analyzer-3.35.5.drv': 1 dependencies couldn't be built
```
Also on Hydra, e.g. https://hydra.nixos.org/build/145040451
