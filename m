From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iproute2: Remove import from derivation
Date: Sat, 30 Sep 2023 16:02:10 +0000
Message-ID: <242453.rc1341979356@nixpkgs.nixlore.dev>
In-Reply-To: <242453.rc1338323843@nixpkgs.nixlore.dev>
References: <242453@nixpkgs.nixlore.dev> <242453.rc1338323843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242453#discussion_r1341979356
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/iproute2.nix b/nixos/modules/config/iproute2.nix
> @@ -4,6 +4,17 @@ with lib;
> [...]
> +  etc_iproute2 = pkgs.stdenv.mkDerivation {
> +    name = "etc-iproute2";
> +    src = pkgs.iproute2;
> +    buildPhase = ''
> +      mkdir $out
> +      ln -s $src/etc/iproute2/* $out/
> +      rm -f $out/rt_tables
> +      echo ${lib.escapeShellArg cfg.rttablesExtraConfig} | cat $src/etc/iproute2/rt_tables - > $out/rt_tables

That seems good! Didn't know about toFile, it's implemented and works fine in my local tests.
