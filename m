From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unionfs-fuse: enable darwin
Date: Mon, 08 Mar 2021 20:22:32 +0000
Message-ID: <115318.rc589722339@nixpkgs.nixlore.dev>
In-Reply-To: <115318.rc589070089@nixpkgs.nixlore.dev>
References: <115318@nixpkgs.nixlore.dev> <115318.rc589070089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115318#discussion_r589722339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/unionfs-fuse/default.nix b/pkgs/tools/filesystems/unionfs-fuse/default.nix
> @@ -39,7 +47,7 @@ stdenv.mkDerivation rec {
>      description = "FUSE UnionFS implementation";
>      homepage = "https://github.com/rpodgorny/unionfs-fuse";
>      license = licenses.bsd3;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

> Do we have some agreement that platform.unix is basically linux + darwin?

Basically it is. platforms is mostly for hydra and we do not have any other OS on hydra and BSD, SunOS, Cygwin and Redox is mostly untested all over nixpkgs.
