From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Fri, 02 Apr 2021 11:45:13 +0000
Message-ID: <116074.rc606201080@nixpkgs.nixlore.dev>
In-Reply-To: <116074.rc605837362@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.rc605837362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r606201080
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -0,0 +1,1079 @@
> [...]
> +        description = ''
> +          The discourse package to use.
> +        '';
> +      };
> +
> +      hostname = lib.mkOption {
> +        type = lib.types.str;
> +        default = config.networking.hostName;

Yep, that's more reasonable. It required some working around `config.networking.domain` being `null`, but is definitely what we want.
