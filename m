From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 28 Feb 2022 12:01:20 +0000
Message-ID: <161788.rc815827409@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.67b5b4cabfee@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.67b5b4cabfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r815827409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix
> @@ -0,0 +1,17 @@
> [...]
> +{
> +  imports = [ ./installation-cd-graphical-base.nix ];
> +  environment.systemPackages = [
> +    # Calamares for graphical installation
> +    pkgs.libsForQt5.kpmcore
> +    pkgs.calamares-nixos
> +    calamares-nixos-autostart
> +    pkgs.calamares-nixos-extensions

```suggestion
  calamares-nixos-autostart = pkgs.makeAutostartItem { name = "calamares"; package = pkgs.calamares-nixos; };
in
{
  imports = [ ./installation-cd-graphical-base.nix ];
  environment.systemPackages = with pkgs; [
    # Calamares for graphical installation
    libsForQt5.kpmcore
    calamares-nixos
    calamares-nixos-autostart
    calamares-nixos-extensions
```
