From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plasma5: reduce overlapping withs
Date: Mon, 23 May 2022 19:54:53 +0000
Message-ID: <172777.rc879818230@nixpkgs.nixlore.dev>
In-Reply-To: <172777.rc878848623@nixpkgs.nixlore.dev>
References: <172777@nixpkgs.nixlore.dev> <172777.rc878848623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172777#discussion_r879818230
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

I couldn't run the tests on this pull request without adding `kdeGear` back. :shrug:
