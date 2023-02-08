From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 15:56:07 +0000
Message-ID: <215324.rc1100344840@nixpkgs.nixlore.dev>
In-Reply-To: <215324.patch.d041641b1abc@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev> <215324.patch.d041641b1abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#discussion_r1100344840
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -68,12 +68,34 @@ let
> [...]
> +    nativeBuildInputs = [ pkgs.nixos-render-docs ];
> +  } ''
> +    mkdir $out
> +    cd $out
> +    cp -r --no-preserve=all $inputs/* .
> +
> +    declare -a convert_args
> +    for mf in $(find . -type f -regex '.*\.md$'); do

```suggestion
    for mf in $(find . -type f -name '*.md'); do
```
Also not a fan of the `$(find)` idiom. I'd prefer at least something like
```bash
while read -r mf; do
  ...
done < <(find . -type f -name '*.md')
```
See https://mywiki.wooledge.org/BashFAQ/001
