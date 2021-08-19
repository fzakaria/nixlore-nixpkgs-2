From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Thu, 19 Aug 2021 22:46:07 +0000
Message-ID: <126435.rc692534607@nixpkgs.nixlore.dev>
In-Reply-To: <126435.rc691844968@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev> <126435.rc691844968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#discussion_r692534607
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -44,7 +44,14 @@ in {
>  
>      hardware.steam-hardware.enable = true;
>  
> -    environment.systemPackages = [ steam steam.run ];
> +    environment.systemPackages = [

im actually not sure how the fhsenv gets the ICD files to use. If i knew that, i think i could come up with a better/cleaner solution.
as for pulling in nvidia, i think it will... i'm unsure how else to handle it other than a manual switch to toggle it on, but that then adds another toggle on top of enabling the steam module for nvidia users, or a switch to toggle it off for non-nvidia users.
