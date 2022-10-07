From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-daemon: make checkConfig fully disable nix.conf validation
Date: Fri, 07 Oct 2022 17:54:28 +0000
Message-ID: <161124.rc990368111@nixpkgs.nixlore.dev>
In-Reply-To: <161124.patch.bf6d84958df3@nixpkgs.nixlore.dev>
References: <161124@nixpkgs.nixlore.dev> <161124.patch.bf6d84958df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161124#discussion_r990368111
X-GitHub-Login: SuperSandro2000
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

```suggestion
      checkAllErrors = mkOption {
        type = types.bool;
        default = true;
        description = lib.mdDoc ''
          If enabled (the default), checks the nix.conf parsing for any kind of error. When disabled, checks only for unknown settings.
        '';
      };
```
Maybe add a scenario when this is helpful to make it easier for people to know when to use this?
