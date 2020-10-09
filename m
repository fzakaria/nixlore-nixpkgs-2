From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Fri, 09 Oct 2020 16:06:26 +0000
Message-ID: <100057.rc502532070@nixpkgs.nixlore.dev>
In-Reply-To: <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r502532070
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -205,9 +201,7 @@ in
>          KERNEL=="i2c-[0-9]*", TAG+="uaccess"
>        '';
>  
> -      environment.systemPackages =
> -        with qt5; with libsForQt5;
> -        with plasma5; with kdeApplications; with kdeFrameworks;
> +      environment.systemPackages = with pkgs; with qt5; with libsForQt5; with plasma5; with kdeApplications;

this looks like something from the rebase. please revert
