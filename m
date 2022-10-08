From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-daemon: make checkConfig fully disable nix.conf validation
Date: Sat, 08 Oct 2022 12:20:25 +0000
Message-ID: <161124.rc990635305@nixpkgs.nixlore.dev>
In-Reply-To: <161124.rc990368111@nixpkgs.nixlore.dev>
References: <161124@nixpkgs.nixlore.dev> <161124.rc990368111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161124#discussion_r990635305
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

Sure, if you're motivated to find out, go ahead.

I'm not, so I opted to just retain the old behaviour as an option. It's also not like this option really costs us anything. It's not very complex and might help someone's odd use-case.
