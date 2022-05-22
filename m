From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plasma5: reduce overlapping withs
Date: Sun, 22 May 2022 11:48:20 +0000
Message-ID: <172777.rc878848623@nixpkgs.nixlore.dev>
In-Reply-To: <172777.patch.44a7bc0b06bb@nixpkgs.nixlore.dev>
References: <172777@nixpkgs.nixlore.dev> <172777.patch.44a7bc0b06bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172777#discussion_r878848623
X-GitHub-Login: ttuegel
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

The second group of packages below all come from `kdeGear`. If we want to avoid overlapping `with`s, then we need to break up this list because `kdeGear` is still required.
