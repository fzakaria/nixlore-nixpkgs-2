From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/osmo-hlr: init. nixos/osmo-msc: init
Date: Mon, 26 Jun 2023 08:28:51 +0000
Message-ID: <239456.rc1241818146@nixpkgs.nixlore.dev>
In-Reply-To: <239456.patch.b95eb1b4ef82@nixpkgs.nixlore.dev>
References: <239456@nixpkgs.nixlore.dev> <239456.patch.b95eb1b4ef82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239456#discussion_r1241818146
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/osmocom/osmo-hlr.nix b/nixos/modules/services/networking/osmocom/osmo-hlr.nix
> @@ -0,0 +1,92 @@
> [...]
> +        default = [ ];
> +        type = lib.types.listOf lib.types.str;
> +        example = [ "--timestamp" ];
> +        description = lib.mdDoc ''
> +          Flags to append to the program call
> +          '';
> +      };
> +      settings = lib.mkOption {

`settings` is usually used for RFC42 compliant options
Prefer `config` or `configFile` and use the appropriate `mkDefault` so that it's easier for users to manipulate
