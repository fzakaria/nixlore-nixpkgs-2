From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: Change plugdev group to openrazer
Date: Wed, 21 Jul 2021 00:27:01 +0000
Message-ID: <130625.rc673577415@nixpkgs.nixlore.dev>
In-Reply-To: <130625.rc672234986@nixpkgs.nixlore.dev>
References: <130625@nixpkgs.nixlore.dev> <130625.rc672234986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130625#discussion_r673577415
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -49,7 +49,11 @@ in
> [...]
>    options = {
>      hardware.openrazer = {
> -      enable = mkEnableOption "OpenRazer drivers and userspace daemon";
> +      enable = mkEnableOption ''
> +        OpenRazer drivers and userspace daemon.
> +        Any users that wish to make use of the daemon need to be
> +        members of the "plugdev" group.
> +      '';

I have added the reasoning behind the change to the documentation. 

As for security wrappers, I don't know either, never had to look at anything like that. From a cursory read around docs on the internet, maybe there is something that could be done with them in the openrazer-daemon side, but I don't think there is anything to do in linuxPackages.openrazer. I'd have to find some time to properly research this to see what might be doable or even if it makes sense to use security.wrappers.
