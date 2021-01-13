From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/libinput: separate settings by mouse/touchpad
Date: Wed, 13 Jan 2021 07:27:19 +0000
Message-ID: <108909.rc556311022@nixpkgs.nixlore.dev>
In-Reply-To: <108909.rc555468994@nixpkgs.nixlore.dev>
References: <108909@nixpkgs.nixlore.dev> <108909.rc555468994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108909#discussion_r556311022
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -3,23 +3,18 @@
> [...]
> -  options = {
> -
> -    services.xserver.libinput = {
> -
> -      enable = mkEnableOption "libinput";
> +    xorgBool = v: if v then "on" else "off";
>  
> +    mkConfigForDevice = deviceType: {

I think I'd prefer adding the type-specific options not here but where we use the function, like `touchpad = mkConfigForDevice "touchpad" // { tapToClick = mkOption …; };`
