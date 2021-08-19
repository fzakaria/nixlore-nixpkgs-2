From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Thu, 19 Aug 2021 21:55:11 +0000
Message-ID: <126435.rc692512834@nixpkgs.nixlore.dev>
In-Reply-To: <126435.rc691844968@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev> <126435.rc691844968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#discussion_r692512834
X-GitHub-Login: L-as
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

I just checked, and yeah, they look similar but they point to different store paths, so it wouldn't work.
