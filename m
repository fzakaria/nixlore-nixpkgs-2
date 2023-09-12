From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eza: create exa compatiblity symlink
Date: Tue, 12 Sep 2023 04:11:48 +0000
Message-ID: <254600.rc1322332420@nixpkgs.nixlore.dev>
In-Reply-To: <254600.patch.82528feb691f@nixpkgs.nixlore.dev>
References: <254600@nixpkgs.nixlore.dev> <254600.patch.82528feb691f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254600#discussion_r1322332420
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/eza/default.nix b/pkgs/tools/misc/eza/default.nix
> @@ -43,6 +46,8 @@ rustPlatform.buildRustPackage rec {
>        --bash completions/bash/eza \
>        --fish completions/fish/eza.fish \
>        --zsh completions/zsh/_eza
> +  '' + lib.optionalString exaAlias ''
> +    ln -s $out/bin/eza $out/bin/exa

To be simpler:

```suggestion
    ln -s eza $out/bin/exa
```

It'll be rewritten to be relative anyway.

> `eza> rewriting symlink /nix/store/pdy2gxifbz4xp55wvf3y6a03g2bv6kwf-eza-0.11.0/bin/exa to be relative to /nix/store/pdy2gxifbz4xp55wvf3y6a03g2bv6kwf-eza-0.11.0`
