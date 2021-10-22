From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] linuxPackages_5_10_hardened: fix patching conflict with patchShebang
Date: Fri, 22 Oct 2021 16:45:30 +0000
Message-ID: <141681.rc734697634@nixpkgs.nixlore.dev>
In-Reply-To: <141681.rc731667624@nixpkgs.nixlore.dev>
References: <141681@nixpkgs.nixlore.dev> <141681.rc731667624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141681#discussion_r734697634
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -123,7 +123,11 @@ let
> [...]
>          sed -i Makefile -e 's|--build-id=[^ ]*|--build-id=none|'
>  
> -        patchShebangs scripts
> +        # Some hardened patches now remove certain files in the scripts directory, so we need to wait
> +        # to patch all scripts in the entire directory until after patches are applied.
> +        # scripts/ld-version.sh is still called when generating a configfile for a kernel, so it needs
> +        # to be patched prior to patchPhase
> +        patchShebangs scripts/ld-version.sh

I'm not exactly sure why, but it looks like ld-version.sh gets executed during the patchPhase.
