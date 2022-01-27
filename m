From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-2048: init at 3.38.2
Date: Thu, 27 Jan 2022 10:41:21 +0000
Message-ID: <156978.rc793477208@nixpkgs.nixlore.dev>
In-Reply-To: <156978.patch.617d557d3bdd@nixpkgs.nixlore.dev>
References: <156978@nixpkgs.nixlore.dev> <156978.patch.617d557d3bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156978#discussion_r793477208
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -564,11 +564,12 @@ in
> [...]
>      (mkIf serviceCfg.games.enable {
> -      environment.systemPackages = (with pkgs.gnome; removePackagesByName [
> +      environment.systemPackages = (with pkgs.gnome; with pkgs; removePackagesByName [
>          aisleriot
>          atomix
>          five-or-more
>          four-in-a-row
> +        gnome-2048

It would be nicer to  use explicit `pkgs.gnome-2048` to make the origin clearer, rather than crossing `with` streams.
