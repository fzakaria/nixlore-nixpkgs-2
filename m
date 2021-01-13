From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/libinput: separate settings by mouse/touchpad
Date: Wed, 13 Jan 2021 12:50:43 +0000
Message-ID: <108909.rc556496577@nixpkgs.nixlore.dev>
In-Reply-To: <108909.rc555468994@nixpkgs.nixlore.dev>
References: <108909@nixpkgs.nixlore.dev> <108909.rc555468994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108909#discussion_r556496577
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

Yeah, this makes sense. Once this PR is merged I will look at it.
