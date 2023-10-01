From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iproute2: Remove import from derivation
Date: Sun, 01 Oct 2023 05:38:23 +0000
Message-ID: <242453.rc1342078431@nixpkgs.nixlore.dev>
In-Reply-To: <242453.patch.b320ce210c5c@nixpkgs.nixlore.dev>
References: <242453@nixpkgs.nixlore.dev> <242453.patch.b320ce210c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242453#discussion_r1342078431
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
> +      cat $src/etc/iproute2/rt_tables ${builtins.toFile cfg.rttablesExtraConfig} > $out/rt_tables

`builtins.toFile` accepts two arguments, file name and contents: <https://nixos.org/manual/nix/stable/language/builtins.html#builtins-toFile>.
