From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: Change plugdev group to openrazer
Date: Mon, 19 Jul 2021 12:05:12 +0000
Message-ID: <130625.rc672237620@nixpkgs.nixlore.dev>
In-Reply-To: <130625.rc672234986@nixpkgs.nixlore.dev>
References: <130625@nixpkgs.nixlore.dev> <130625.rc672234986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130625#discussion_r672237620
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

ah, that's a very good suggestion, I'll take a stab at it, sure
