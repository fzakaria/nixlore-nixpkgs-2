From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx: adapt to upstream derivation, fix build function
Date: Thu, 18 May 2023 20:40:36 +0000
Message-ID: <189123.rc1198283117@nixpkgs.nixlore.dev>
In-Reply-To: <189123.rc959738789@nixpkgs.nixlore.dev>
References: <189123@nixpkgs.nixlore.dev> <189123.rc959738789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189123#discussion_r1198283117
X-GitHub-Login: blaggacao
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

They are part of the secondary eval loop that styx does internally, similar to how `colmena` ships with `/hive/eval.nix` (although as constant as part of the rust code).
