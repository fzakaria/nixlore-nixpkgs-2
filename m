From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solaar: 1.1.3 -> 1.1.4 and clean up
Date: Wed, 06 Jul 2022 04:35:31 +0000
Message-ID: <180191.rc914405945@nixpkgs.nixlore.dev>
In-Reply-To: <180191.rc913977429@nixpkgs.nixlore.dev>
References: <180191@nixpkgs.nixlore.dev> <180191.rc913977429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180191#discussion_r914405945
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24846,7 +24846,9 @@ with pkgs;
>  
>    logiops = callPackage ../misc/drivers/logiops { };
>  
> -  logitech-udev-rules = callPackage ../os-specific/linux/logitech-udev-rules { };
> +  # ltunifi and solaar both provide udev rules but solaar's rules are more
> +  # up-to-date so we simply use that instead of having to maintain our own rules
> +  logitech-udev-rules = solaar.udev;

I don't care about this point enough, happy with whatever you choose.
