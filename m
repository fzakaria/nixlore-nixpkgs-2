From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix evaluation and build on aarch64 systems
Date: Fri, 16 Jun 2023 07:35:07 +0000
Message-ID: <237873.rc1231896285@nixpkgs.nixlore.dev>
In-Reply-To: <237873.rc1231596787@nixpkgs.nixlore.dev>
References: <237873@nixpkgs.nixlore.dev> <237873.rc1231596787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237873#discussion_r1231896285
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -654,6 +668,21 @@ in
> [...]
>  
> +      # Export kernel_neon_* symbols again.
> +      # This change is necessary until ZFS figures out a solution
> +      # with upstream or in their build system to fill the gap for
> +      # this symbol.
> +      # In the meantime, we restore what was once a working piece of code
> +      # in the kernel.
> +      boot.kernelPatches = lib.optional (cfgZfs.removeLinuxDRM && pkgs.stdenv.hostPlatform.system == "aarch64-linux") {

Its not possible to check the kernel version here. This will lead to infinite recursion.
