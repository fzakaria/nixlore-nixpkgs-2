From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iproute2: Remove import from derivation
Date: Sat, 07 Oct 2023 19:27:55 +0000
Message-ID: <242453.rc1349565041@nixpkgs.nixlore.dev>
In-Reply-To: <242453.rc1342078431@nixpkgs.nixlore.dev>
References: <242453@nixpkgs.nixlore.dev> <242453.rc1342078431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242453#discussion_r1349565041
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
> +      cat $src/etc/iproute2/rt_tables ${builtins.toFile cfg.rttablesExtraConfig} > $out/rt_tables

Thanks. Fixed that in my local nixfiles but forgot to copy that fix before committing/pushing...
