From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cinnamon: make it possible to remove core packages
Date: Wed, 09 Nov 2022 14:51:06 +0000
Message-ID: <200167.rc1018040483@nixpkgs.nixlore.dev>
In-Reply-To: <200167.rc1017978571@nixpkgs.nixlore.dev>
References: <200167@nixpkgs.nixlore.dev> <200167.rc1017978571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200167#discussion_r1018040483
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -123,14 +123,19 @@ in
> [...]
> -      environment.systemPackages = with pkgs.cinnamon // pkgs; [
> +      environment.systemPackages = with pkgs.cinnamon // pkgs; ([
> +        # session requirements
> +        cinnamon-common
> +        cinnamon-screensaver
> +        nemo
> +        networkmanagerapplet # also nm-applet not needed
> +      ] ++ utils.removePackagesByName [

TBH I actually don't know what people want to remove :woman_shrugging: , but anyway now the list only includes accessibility package and theme package, hope it will make more sense (since what to exclude is something that should be explicitly set by users, I assume users know what they are doing when adding pkgs to `environment.cinnamon.excludePackages`)
