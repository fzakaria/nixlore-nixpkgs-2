From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: Update back to 11.3 on Darwin
Date: Sun, 20 Nov 2022 06:17:37 +0000
Message-ID: <196565.rc1027232254@nixpkgs.nixlore.dev>
In-Reply-To: <196565.patch.ddb5ea3e6989@nixpkgs.nixlore.dev>
References: <196565@nixpkgs.nixlore.dev> <196565.patch.ddb5ea3e6989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196565#discussion_r1027232254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -47,13 +47,7 @@ with lib;
> [...]
> -    # The patch below for aarch64-darwin does not apply to 11.3.0 and an
> -    # updated version is not available. Keep aarch64-darwin on 11.2.0 so the
> -    # large body of packages which depend on gfortran are still functional
> -    # until GCC 12 is the default.
> -    # On x86_64-darwin, building libgcc suffers from some different issues with 11.3.0.
> -    version = if stdenv.isDarwin then
> -      "${majorVersion}.2.0" else "${majorVersion}.3.0";
> +    version = "${majorVersion}.3.0";

Instead of manually setting majorVersion we should use ``lib.versions.major version``
