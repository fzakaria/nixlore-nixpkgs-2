From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xserver exclude packages
Date: Mon, 11 Apr 2022 12:59:19 +0000
Message-ID: <168194.rc847299348@nixpkgs.nixlore.dev>
In-Reply-To: <168194.patch.28539842d8c2@nixpkgs.nixlore.dev>
References: <168194@nixpkgs.nixlore.dev> <168194.patch.28539842d8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168194#discussion_r847299348
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -541,7 +541,7 @@ in
>  
>      # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/3.38.0/elements/core/meta-gnome-core-developer-tools.bst
>      (mkIf serviceCfg.core-developer-tools.enable {
> -      environment.systemPackages = (with pkgs.gnome; removePackagesByName [
> +      environment.systemPackages = (with pkgs.gnome; utils.removePackagesByName [

With the `with`, it might be nicer to use `lib.utils` to make it more explicit where it comes from.
