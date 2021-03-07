From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unionfs-fuse: enable darwin
Date: Sun, 07 Mar 2021 19:28:34 +0000
Message-ID: <115318.rc589075828@nixpkgs.nixlore.dev>
In-Reply-To: <115318.rc589070089@nixpkgs.nixlore.dev>
References: <115318@nixpkgs.nixlore.dev> <115318.rc589070089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115318#discussion_r589075828
X-GitHub-Login: kalekseev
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

If I understand it right that would enable all unixes while that pr only fixes darwin build. https://github.com/NixOS/nixpkgs/blob/4d100429b57ea7406576c736448e9921ac4bdffc/lib/systems/inspect.nix#L38  Do we have some agreement that platform.unix is basically linux + darwin?
