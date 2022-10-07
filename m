From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-daemon: make checkConfig fully disable nix.conf validation
Date: Fri, 07 Oct 2022 18:28:08 +0000
Message-ID: <161124.rc990397323@nixpkgs.nixlore.dev>
In-Reply-To: <161124.rc990368111@nixpkgs.nixlore.dev>
References: <161124@nixpkgs.nixlore.dev> <161124.rc990368111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161124#discussion_r990397323
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -383,8 +383,15 @@ in
> [...]
> +
> +      checkAllErrors = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = lib.mdDoc ''
> +          If enabled (the default), checks the nix.conf parsing for any kind of error. When disabled, only unknown settings are checked for.
>          '';
>        };

I don't actually know any scenario where you might want this but that's how the option worked before, so I retained that functionality.
