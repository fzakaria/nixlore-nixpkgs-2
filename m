From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 01 Mar 2022 20:17:34 +0000
Message-ID: <161788.rc817109215@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.67b5b4cabfee@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.67b5b4cabfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r817109215
X-GitHub-Login: davidak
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

this would remove nano, perl (might be needed for some nixos tools but no issue noticed), rsync (people might wart to use to sync their config.)

`systemPackages` might be fine here
