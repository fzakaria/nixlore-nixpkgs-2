From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/teeworlds: migrate to rfc42 settings
Date: Tue, 24 Jan 2023 18:19:09 +0000
Message-ID: <185492.rc1085717822@nixpkgs.nixlore.dev>
In-Reply-To: <185492.patch.f831afe48c4e@nixpkgs.nixlore.dev>
References: <185492@nixpkgs.nixlore.dev> <185492.patch.f831afe48c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185492#discussion_r1085717822
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/teeworlds.nix b/nixos/modules/services/games/teeworlds.nix
> @@ -1,96 +1,116 @@
> [...]
> +            default = null;
> +            description = lib.mdDoc ''
> +              Name of the server. Defaults to 'unnamed server'.
> +            '';
> +          };
> +
> +          sv_register = mkOption {
> +            type = types.int;

If we change the type, we should use `mkChangedOptionModule`; however here we should keep this as `bool` and map to 0/1 when writing the config.
