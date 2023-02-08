From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 16:04:41 +0000
Message-ID: <215324.rc1100355873@nixpkgs.nixlore.dev>
In-Reply-To: <215324.rc1100344840@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev> <215324.rc1100344840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#discussion_r1100355873
X-GitHub-Login: pennae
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

that's how md-to-db did it, we opted for `$(...)` here because it's more concise, guaranteed to work with the current filenames, and will be temporary to boot. in the end all of this will go into a hierarchy of toml files or similar, the bash parts of the conversion will go away completely.
