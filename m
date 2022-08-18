From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: assorted build cleanups
Date: Thu, 18 Aug 2022 14:09:44 +0000
Message-ID: <187252.rc949182265@nixpkgs.nixlore.dev>
In-Reply-To: <187252.rc949063247@nixpkgs.nixlore.dev>
References: <187252@nixpkgs.nixlore.dev> <187252.rc949063247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187252#discussion_r949182265
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -146,6 +142,11 @@ let
>          fi
>  
>          patchShebangs scripts
> +
> +        # also patch arch-specific install scripts
> +        for i in $(find arch -name install.sh); do
> +            patchShebangs "$i"
> +        done

Won't work, `patchShebangs` is a shell function.
