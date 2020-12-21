From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Mon, 21 Dec 2020 12:37:22 +0000
Message-ID: <92782.rc546682727@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc524325487@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc524325487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r546682727
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -57,18 +60,22 @@ in stdenv.mkDerivation rec {
>      ''}
>    '';
>  
> -  preConfigure = optionalString (!stdenv.isDarwin) ''
> +  preConfigure = optionalString withCloud ''
> +    mkdir -p externaldeps
> +    cp -r "${mosquitto}/lib" externaldeps/mosquitto;
> +    cp -r "${libwebsockets_3_2}/lib" externaldeps/libwebsockets;

https://gitlab.com/lama-corp/infra/dotshabka/-/commit/f57284ac1851944d1d765c9b323f95cb1d84c51b
