From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for disabling plugins
Date: Thu, 11 Feb 2021 08:14:15 +0000
Message-ID: <112493.rc574310951@nixpkgs.nixlore.dev>
In-Reply-To: <112493.patch.fe109b7b2998@nixpkgs.nixlore.dev>
References: <112493@nixpkgs.nixlore.dev> <112493.patch.fe109b7b2998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112493#discussion_r574310951
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -1,12 +1,34 @@
> [...]
> +  hasDisabledPlugins = builtins.length cfg.disabledPlugins > 0;
>  
> -in {
> +in
> +{
> +  imports = [
> +    (mkRenamedOptionModule [ "hardware" "bluetooth" "config" ] [ "hardware" "bluetooth" "settings" ])
> +    (mkRemovedOptionModule [ "hardware" "bluetooth" "extraConfig" ] "Use hardware.bluetooth.settings")

This could probably use some more detailed instructions. Maybe a link to [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) for the motivation.
