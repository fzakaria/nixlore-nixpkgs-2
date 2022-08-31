From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx: adapt to upstream derivation, fix build function
Date: Wed, 31 Aug 2022 15:37:06 +0000
Message-ID: <189123.rc959738789@nixpkgs.nixlore.dev>
In-Reply-To: <189123.patch.e13b87c5cd6b@nixpkgs.nixlore.dev>
References: <189123@nixpkgs.nixlore.dev> <189123.patch.e13b87c5cd6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189123#discussion_r959738789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/styx/default.nix b/pkgs/applications/misc/styx/default.nix
> @@ -15,27 +13,18 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir $out
> -    install -D -m 777 src/styx.sh $out/bin/styx
>  
> -    mkdir -p $out/share/styx-src
> -    cp -r ./* $out/share/styx-src
> +    install -D -m 777 src/styx.sh $out/bin/styx
> +    cp src/default.nix $out/default.nix
> +    cp src/styx-config.nix $out/styx-config.nix

Why do we need those files in the final package at ``$out/`` ?
