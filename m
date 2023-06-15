From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix evaluation and build on aarch64 systems
Date: Thu, 15 Jun 2023 22:30:11 +0000
Message-ID: <237873.rc1231596787@nixpkgs.nixlore.dev>
In-Reply-To: <237873.patch.d4cab20b3a76@nixpkgs.nixlore.dev>
References: <237873@nixpkgs.nixlore.dev> <237873.patch.d4cab20b3a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237873#discussion_r1231596787
X-GitHub-Login: lopsided98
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

I think this should only apply the patch if the kernel is at least 6.2
