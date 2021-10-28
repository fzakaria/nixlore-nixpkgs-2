From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] linuxPackages_5_10_hardened: fix patching conflict with patchShebang
Date: Thu, 28 Oct 2021 00:16:31 +0000
Message-ID: <141681.rc737933310@nixpkgs.nixlore.dev>
In-Reply-To: <141681.patch.2590f714c826@nixpkgs.nixlore.dev>
References: <141681@nixpkgs.nixlore.dev> <141681.patch.2590f714c826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141681#discussion_r737933310
X-GitHub-Login: ivan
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

maybe something like this to clear up the "patch" ambiguity 

> Some linux-hardened patches now remove certain files from the scripts directory, so we cannot `patchShebangs scripts` until after the patches are applied. However, we must fix `scripts/ld-version.sh` here before patchPhase because it is executed to generate a configfile for the kernel.
