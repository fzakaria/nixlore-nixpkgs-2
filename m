From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Thu, 19 Aug 2021 23:04:18 +0000
Message-ID: <126435.rc692547318@nixpkgs.nixlore.dev>
In-Reply-To: <126435.rc691844968@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev> <126435.rc691844968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#discussion_r692547318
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

From what I can tell, the `icd` files you have are driver-specific, and are currently in `/run/opengl-driver/share/...`.
I took a look at this, and in the FHS that is made, we still have access to this folder, so you might be able to just add all the `icd` files in `/run/opengl-driver/share/vulkan/icd.d/` to `VK_ICD_FILENAMES` for Steam. I am also not sure where the current `icd` files in `/usr/` come from.

In essence, taking the existing `VK_ICD_FILENAMES`, and appending to it itself, but with `/usr` replaced with `/run/opengl-driver`, might make it all work magically.
