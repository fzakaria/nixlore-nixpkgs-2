From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: add XDG_SESSION_ID to systemd user environment
Date: Sat, 05 Sep 2020 13:36:20 +0000
Message-ID: <93764.rc483951838@nixpkgs.nixlore.dev>
In-Reply-To: <93764.patch.660882d88301@nixpkgs.nixlore.dev>
References: <93764@nixpkgs.nixlore.dev> <93764.patch.660882d88301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93764#discussion_r483951838
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -70,6 +63,12 @@ let
>            ${xorg.xrdb}/bin/xrdb -merge ~/.Xdefaults
>        fi
>  
> +      # Import environment variables into the systemd user environment.
> +      ${optionalString (cfg.displayManager.importedVariables != []) (
> +        "${config.systemd.package}/bin/systemctl --user import-environment "

This should be ` /run/current-system/systemd/bin/systemctl` - we always want to signal systemctl from the currently running systemd, not whatever systemd the (now switched-to) configuration should be running with.

Also see https://github.com/NixOS/nixpkgs/pull/88492 which originally introduced it like that.
