From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasquatch: pass -fcommon to fix build on -fno-common toolchains
Date: Sun, 05 Dec 2021 05:15:32 +0000
Message-ID: <147627.rc762512010@nixpkgs.nixlore.dev>
In-Reply-To: <147627.patch.7af3fcd424e5@nixpkgs.nixlore.dev>
References: <147627@nixpkgs.nixlore.dev> <147627.patch.7af3fcd424e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147627#discussion_r762512010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -45,7 +45,10 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      # Drop blanket -Werror to avoid build failure on fresh toolchains
>      # like gcc-11.
> -    substituteInPlace squashfs-tools/Makefile --replace ' -Werror' ' '
> +    # Add -fcommon as a woarkaround for compiler that default to -fno-common
> +    # like upstream gcc-10 or clang-11. Will be fixed upstream at:
> +    #   https://github.com/devttys0/sasquatch/pull/44
> +    substituteInPlace squashfs-tools/Makefile --replace ' -Werror' ' -fcommon'

Can we fetch the patch?
