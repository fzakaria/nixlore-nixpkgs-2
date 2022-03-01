From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Tue, 01 Mar 2022 05:16:10 +0000
Message-ID: <161158.rc816455293@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc816444296@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc816444296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r816455293
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -247,7 +247,10 @@ let
>              musleabi = lib.systems.parse.abis.musleabi;
>              musleabihf = lib.systems.parse.abis.musleabihf;
>            }.${stdenv.hostPlatform.parsed.abi.name}
> -            or lib.systems.parse.abis.musl;
> +            or (if      stdenv.hostPlatform.isMips64n32 then lib.systems.parse.abis.muslabin32
> +                # commented out because glibc does not yet understand *-muslabi64
> +                #else if stdenv.hostPlatform.isMips64n64 then lib.systems.parse.abis.muslabi64
> +                else lib.systems.parse.abis.musl);

testing now...
