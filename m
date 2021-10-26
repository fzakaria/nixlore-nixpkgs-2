From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Tue, 26 Oct 2021 20:57:32 +0000
Message-ID: <142758.rc736913368@nixpkgs.nixlore.dev>
In-Reply-To: <142758.patch.4d69ad4b1f41@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.patch.4d69ad4b1f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r736913368
X-GitHub-Login: pennae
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

that isn't quite what we meant about keeping two different files, we meant to then use what is here `${registrationFile}.new` for synapse instead of renaming it over the previous version (ideally using eg `${registrationFile}.generated` for the generated version and `${registrationFile}` for synapse, but that's details).

it does solve the problem of sponge truncating files, so :+1:
