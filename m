From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 03 Mar 2022 20:17:44 +0000
Message-ID: <161788.rc819031236@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc817109215@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc817109215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r819031236
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -35,7 +35,7 @@ with lib;
>    # Enable sound in graphical iso's.
>    hardware.pulseaudio.enable = true;
>  
> -  environment.systemPackages = [
> +  environment.defaultPackages = [

I wanted to remove all of those 'extra' packages for faster build time. It was quite hard to remove these when they are part of `systemPackages` (which _also_ includes critical packages). Having them part of `defaultPackages` allows:

```nix
environment.defaultPackages = mkVMOverride [ ];
```
