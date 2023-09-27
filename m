From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iproute2: Remove import from derivation
Date: Wed, 27 Sep 2023 09:23:18 +0000
Message-ID: <242453.rc1338323843@nixpkgs.nixlore.dev>
In-Reply-To: <242453.patch.b320ce210c5c@nixpkgs.nixlore.dev>
References: <242453@nixpkgs.nixlore.dev> <242453.patch.b320ce210c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242453#discussion_r1338323843
X-GitHub-Login: linyinfeng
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

The module works well on my machine.

But `echo ${lib.escapeShellArg cfg.rttablesExtraConfig}` might be a little bit wired here. Is this a reliable way to pass arbitrary nix string to a shell pipe? Or what is the standard way to append a nix string to a file in `stdenv`?
