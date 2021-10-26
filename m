From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Tue, 26 Oct 2021 21:09:13 +0000
Message-ID: <142758.rc736923883@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc736913368@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc736913368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r736923883
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,200 @@
> [...]
> +        # Overwrite the registration file with our generated one (the config may have changed since then),
> +        # but keep the tokens. Two step procedure to be failure safe
> +        ${pkgs.yq}/bin/yq --slurp \
> +          '.[0] + (.[1] | {as_token, hs_token})' \
> +          ${bridgeConfig} \
> +          ${registrationFile} \
> +          > ${registrationFile}.new
> +        mv -f ${registrationFile}.new ${registrationFile}

Yeah, I decided against having two different files if I could do it with one.
