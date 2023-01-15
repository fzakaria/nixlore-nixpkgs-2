From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sun, 15 Jan 2023 04:15:05 +0000
Message-ID: <201734.rc1070497147@nixpkgs.nixlore.dev>
In-Reply-To: <201734.patch.65e307825c22@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev> <201734.patch.65e307825c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#discussion_r1070497147
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -88,13 +88,32 @@ rec {
> [...]
> +        (result.overrideAttrs args) #// {
> +          # is this even necessary?
> +          # nix-diff shows no difference in cross/non
> +          # nix-diff $(nix eval --raw "nixpkgs/$(git merge-base upstream/master HEAD)#nix.drvPath") $(nix eval --raw ".#nix.drvPath")
> +          # nix-diff $(nix eval --raw "nixpkgs/$(git merge-base upstream/master HEAD)#pkgsCross.aarch64-multiplatform.nix.drvPath") $(nix eval --raw ".#pkgsCross.aarch64-multiplatform.nix.drvPath")
> +          #overrideAttrs = fdrv:
> +          #  overrideResult (x: x.overrideAttrs fdrv);
> +        #}

the overrideAttrs attr was added in commit https://github.com/nixos/nixpkgs/commit/39b64b52ed349bb7b6f26f50013335d76d1605f6

the commit message says

> Also update `makeOverridable` so that uses of `overrideAttrs` can be
followed by `override` and `overrideDerivation`, i.e. they can be
mix-and-matched.

but it seems not necessary anymore

```
nix-repl> (bash.overrideAttrs(_: { x = "y"; }))
«derivation /nix/store/vk0b51d4bq0ciyrr83nvgrbf51lp5f7s-bash-5.2-p15.drv»

nix-repl> (bash.overrideAttrs(_: { x = "y"; })).override { withDocs = true; }
«derivation /nix/store/y11vah7v46mah4yjj3yj7161fcaq7lkq-bash-5.2-p15.drv»
```
