From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbim-network: init
Date: Wed, 24 Jun 2020 13:53:16 +0000
Message-ID: <91372.rc444910154@nixpkgs.nixlore.dev>
In-Reply-To: <91372.rc444822450@nixpkgs.nixlore.dev>
References: <91372@nixpkgs.nixlore.dev> <91372.rc444822450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91372#discussion_r444910154
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mbim-network.nix b/nixos/modules/services/networking/mbim-network.nix
> @@ -0,0 +1,126 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.mbim-network;
> +
> +  # Transforms "/dev/cdc-wdm0" into "mbim-network-dev-cdc-wdm0" for file and
> +  # systemd unit names.
> +  cleanName = name: "mbim-network${replaceStrings [ "/" ] [ "-" ] name}";

I gave this a try but it seems like the existing hyphen in the device name trips it up:

```
  # Transforms "/dev/cdc-wdm0" into "mbim-network-dev-cdc-wdm0" for file and
  # systemd unit names.
  cleanName = name: "mbim-network-${utils.escapeSystemdPath name}";
```
```
[matt@routnerr-2:/etc/nixos/lib/modules]$ sudo nixos-rebuild -j0 switch
building Nix...
building the system configuration...
error: The path name 'mbim-network-dev-cdc\x2dwdm0.conf' is invalid: the '\' character is invalid. Path names are alphanumeric and can include the symbols +-._?= and must not begin with a period. Note: If 'mbim-network-dev-cdc\x2dwdm0.conf' is a source file and you cannot rename it on disk, builtins.path { name = ... } can be used to give it an alternative name.
(use '--show-trace' to show detailed location information)

```
```

```
