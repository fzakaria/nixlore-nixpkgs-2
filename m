From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Replace make-etc.sh with nix and bash
Date: Fri, 23 Jul 2021 03:52:38 +0000
Message-ID: <131102.rc675292085@nixpkgs.nixlore.dev>
In-Reply-To: <131102.patch.eb7120dc7996@nixpkgs.nixlore.dev>
References: <131102@nixpkgs.nixlore.dev> <131102.patch.eb7120dc7996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131102#discussion_r675292085
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -8,21 +8,61 @@ let
> [...]
> +      mode="$3"
> +      user="$4"
> +      group="$5"
> +
> +      if [[ "$src" = *'*'* ]]; then
> +        # If the source name contains '*', perform globbing.
> +        mkdir -p "$out/etc/$target"
> +        for fn in $src; do

I had to think twice whether this is safe regarding whitespace/newlines in the src as well but it seems so:

```
$ mkdir asdfsda$'\n'asdf
$ mkdir asdfsda$'\n'asdf2
$ for x in asdfsda*; do echo ".$x"; done
.asdfsda
asdf
.asdfsda
asdf2
```
