From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level.nix: add forbiddenDependenciesRegex option
Date: Thu, 01 Dec 2022 17:59:29 +0000
Message-ID: <203956.rc1037416466@nixpkgs.nixlore.dev>
In-Reply-To: <203956.patch.a34d7b67fd83@nixpkgs.nixlore.dev>
References: <203956@nixpkgs.nixlore.dev> <203956.patch.a34d7b67fd83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203956#discussion_r1037416466
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -298,8 +308,22 @@ in
>          config.system.copySystemConfiguration
>          ''ln -s '${import ../../../lib/from-env.nix "NIXOS_CONFIG" <nixos-config>}' \
>              "$out/configuration.nix"
> +        '' +
> +      optionalString
> +        (config.system.forbiddenDependenciesRegex != "")
> +        ''
> +          if devPaths="$(grep -E -- "$forbiddenDependenciesRegex" $closureInfo/store-paths)"; then

These aren't necessarily "devPaths"
