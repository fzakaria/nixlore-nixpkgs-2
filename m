From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: add support for geolocation databases
Date: Wed, 19 Jul 2023 10:18:07 +0000
Message-ID: <244129.rc1267871453@nixpkgs.nixlore.dev>
In-Reply-To: <244129.patch.c9473da2a02c@nixpkgs.nixlore.dev>
References: <244129@nixpkgs.nixlore.dev> <244129.patch.c9473da2a02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244129#discussion_r1267871453
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dae/default.nix b/pkgs/tools/networking/dae/default.nix
> @@ -37,6 +41,20 @@ buildGoModule rec {
> [...]
>  
> +  assetsDrv = symlinkJoin {
> +    name = "dae-assets";
> +    paths = [ v2ray-geoip v2ray-domain-list-community ];
> +  };
> +
> +  postInstall = ''
> +    install -Dm555 "$GOPATH"/bin/dae $out/bin/dae

Isn't this line redundant? (the binary should already be installed in the installPhase)
