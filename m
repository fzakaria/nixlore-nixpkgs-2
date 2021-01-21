From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/libinput: change mouse device defaults
Date: Thu, 21 Jan 2021 18:40:29 +0000
Message-ID: <110350.rc562112502@nixpkgs.nixlore.dev>
In-Reply-To: <110350.patch.bf52524cad44@nixpkgs.nixlore.dev>
References: <110350@nixpkgs.nixlore.dev> <110350.patch.bf52524cad44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350#discussion_r562112502
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -85,7 +91,7 @@ let cfg = config.services.xserver.libinput;
>  
>        middleEmulation = mkOption {
>          type = types.bool;
> -        default = true;
> +        default = mkDefaultForDevice deviceType { };

This option makes sense if your mouse have only two buttons (I think this is the case even for some recent mouses, like Logitech MX Master series, where the scroll doesn't click). But setting the default to false since most mouses have three buttons (generally the scroll is the middle button).
