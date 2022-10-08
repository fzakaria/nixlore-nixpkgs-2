From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-daemon: make checkConfig fully disable nix.conf validation
Date: Sat, 08 Oct 2022 15:55:22 +0000
Message-ID: <161124.rc990657633@nixpkgs.nixlore.dev>
In-Reply-To: <161124.rc990368111@nixpkgs.nixlore.dev>
References: <161124@nixpkgs.nixlore.dev> <161124.rc990368111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161124#discussion_r990657633
X-GitHub-Login: polykernel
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

The purpose of having a check at the derivation level for unknown settings is to emulate checks for attribute names at the module system level. For instance, if every nix.conf setting is transformed to a corresponding typed module option, then

```nix
...
nix.settings = {
  some-unknown-setting = true;
};
...
```

would produce an error on evaluation because `settings.some-unknown-setting` is not defined. However, the current implementation would happily generate the nix.conf with the setting.

The benefit of freeform modules versus mapping all settings to module options is that it is easier to maintain but it comes at a cost of having less stringent type checking at evaluation time.

The reason the intermediate state of checking for unknown settings is needed is because `nix show-config` isn't hermetic. One case I recall where it is necessary to relax the strictness of the check is if the system is not connected to the network, `nix show-config` would output "warning: you don't have Internet access; disabling some network-dependent features" which gets converted to an error, blocking the derivation build.
