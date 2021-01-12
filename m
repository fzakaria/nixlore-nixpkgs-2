From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/libinput: separate settings by mouse/touchpad
Date: Tue, 12 Jan 2021 02:23:14 +0000
Message-ID: <108909.rc555468994@nixpkgs.nixlore.dev>
In-Reply-To: <108909.patch.cd15b3a30a6f@nixpkgs.nixlore.dev>
References: <108909@nixpkgs.nixlore.dev> <108909.patch.cd15b3a30a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108909#discussion_r555468994
X-GitHub-Login: thiagokokada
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

Not every option makes sense for mouse and touchpad here, so probably we will need some `mkIf deviceType == "touchpad"` and `mkIf deviceType == "mouse"`. But I think this can be fixed in another PR since there isn't any clear documentation if option X is never applied for Y device.
