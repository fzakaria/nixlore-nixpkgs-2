From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Fri, 29 Sep 2023 17:30:54 +0000
Message-ID: <247343.rc1341638784@nixpkgs.nixlore.dev>
In-Reply-To: <247343.patch.8aec4b884652@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev> <247343.patch.8aec4b884652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#discussion_r1341638784
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -119,15 +134,18 @@ let
> [...]
>      (map (subOption: ''
> -      curl -X PUT -d ${lib.escapeShellArg (builtins.toJSON cleanedConfig.${subOption})} \
> -        ${cfg.guiAddress}/rest/config/${subOption}
> +      curl -X PUT -d ${
> +        lib.escapeShellArg (builtins.toJSON cleanedConfig.${subOption})
> +      } ${
> +        curlAddressArgs "/rest/config/${subOption}"
> +      }

I don't think this style of of having the string interpolation span multiple lines is necessary here. I think it would be better to keep it in the same style as before. The diff would also look more clear about what has changed.
