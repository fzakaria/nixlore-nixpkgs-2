From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Sat, 18 Nov 2023 20:56:19 +0000
Message-ID: <228387.rc1398271056@nixpkgs.nixlore.dev>
In-Reply-To: <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1398271056
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -262,31 +268,30 @@ in
> [...]
> +        '';
> +        nativeBuildInputs = [ cfg.package ];
> +        preferLocalBuild = true;
> +      } ''
>          # Make sure that the doas.conf file is syntactically valid.
> -        "${pkgs.buildPackages.doas}/bin/doas -C $src && cp $src $out";
> +        doas -C $src
> +        cp $src $out

This script doesn't have `-e` set, so this will say that a config file "validated" even if it didn't. Please go back to the `&& cp`, which is easier to reason about.
