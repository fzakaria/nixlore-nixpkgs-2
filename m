From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plasma5: reduce overlapping withs
Date: Mon, 23 May 2022 19:14:51 +0000
Message-ID: <172777.rc879792039@nixpkgs.nixlore.dev>
In-Reply-To: <172777.rc878848623@nixpkgs.nixlore.dev>
References: <172777@nixpkgs.nixlore.dev> <172777.rc878848623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172777#discussion_r879792039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -455,8 +454,7 @@ in
>        services.xserver.displayManager.defaultSession = mkDefault "plasma";
>  
>        environment.systemPackages =
> -        with libsForQt5;
> -        with plasma5; with kdeGear; with kdeFrameworks;
> +        with plasma5; with kdeFrameworks;

They all end up in libsForQt5/plasma5 because off https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/qt5-packages.nix#L62= which makes this entire list even more confusing.
