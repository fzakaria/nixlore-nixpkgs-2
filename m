From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] linuxPackages_5_10_hardened: fix patching conflict with patchShebang
Date: Thu, 28 Oct 2021 22:16:18 +0000
Message-ID: <141681.rc738811638@nixpkgs.nixlore.dev>
In-Reply-To: <141681.rc737933310@nixpkgs.nixlore.dev>
References: <141681@nixpkgs.nixlore.dev> <141681.rc737933310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141681#discussion_r738811638
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -123,7 +123,11 @@ let
>          # See also https://kernelnewbies.org/BuildId
>          sed -i Makefile -e 's|--build-id=[^ ]*|--build-id=none|'
>  
> -        patchShebangs scripts
> +        # Some hardened patches now remove certain files in the scripts directory, so we need to wait
> +        # to patch all scripts in the entire directory until after patches are applied.

I did a compromise of both statements.
