From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib2geom: fix tests on i686
Date: Fri, 09 Dec 2022 11:42:42 +0000
Message-ID: <204868.rc1044368781@nixpkgs.nixlore.dev>
In-Reply-To: <204868.rc1043924633@nixpkgs.nixlore.dev>
References: <204868@nixpkgs.nixlore.dev> <204868.rc1043924633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204868#discussion_r1044368781
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lib2geom/default.nix b/pkgs/development/libraries/lib2geom/default.nix
> @@ -37,17 +37,17 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [
>      "-D2GEOM_BUILD_SHARED=ON"
>    ];
>  
> -  doCheck = true;
> +  # Enable when this is fixed:
> +  # https://gitlab.com/inkscape/lib2geom/-/issues/49
> +  doCheck = !stdenv.hostPlatform.isi686;

We probably can. The developers already fixed the issue upstream, so we even have a patch for it too.

It's just that I don't think we should touch any other platforms in any way for the sake of i686, and [it was you who contended on another MR](https://github.com/NixOS/nixpkgs/pull/200670#discussion_r1020809390) that conditionally applied patches aren't the best idea either.
