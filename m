From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: merge `/bin` into `/usr`
Date: Wed, 03 Aug 2022 17:36:33 +0000
Message-ID: <185040.rc936964696@nixpkgs.nixlore.dev>
In-Reply-To: <185040.patch.55391c6e9083@nixpkgs.nixlore.dev>
References: <185040@nixpkgs.nixlore.dev> <185040.patch.55391c6e9083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185040#discussion_r936964696
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -229,16 +227,42 @@ in
> [...]
>          rm -f /usr/bin/env
> -        rmdir --ignore-fail-on-non-empty /usr/bin /usr
> -      '';
> +      ''}
> +
> +      # Create (/usr)/bin/sh
> +      ln -sfT ${config.environment.binsh} /bin/.sh.tmp
> +      mv /bin/.sh.tmp /bin/sh # atomically replace /bin/sh

Maybe put it in /usr/bin just for consistency?
