From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for disabling plugins
Date: Tue, 16 Feb 2021 09:44:44 +0000
Message-ID: <112493.rc576684064@nixpkgs.nixlore.dev>
In-Reply-To: <112493.rc574310951@nixpkgs.nixlore.dev>
References: <112493@nixpkgs.nixlore.dev> <112493.rc574310951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112493#discussion_r576684064
X-GitHub-Login: peterhoeg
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

Fixed.
