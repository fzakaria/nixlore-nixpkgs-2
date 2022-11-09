From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cinnamon: make it possible to remove core packages
Date: Wed, 09 Nov 2022 14:02:06 +0000
Message-ID: <200167.rc1017978571@nixpkgs.nixlore.dev>
In-Reply-To: <200167.patch.8380ac45386c@nixpkgs.nixlore.dev>
References: <200167@nixpkgs.nixlore.dev> <200167.patch.8380ac45386c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200167#discussion_r1017978571
X-GitHub-Login: mkg20001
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

not sure if removing some of these packages will accidently break the session. session requirements simply meant what the session desktop file lists as a requirement.
