From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4est: fixed versioning
Date: Mon, 18 Jul 2022 10:08:50 +0000
Message-ID: <180737.rc923173543@nixpkgs.nixlore.dev>
In-Reply-To: <180737.rc922469406@nixpkgs.nixlore.dev>
References: <180737@nixpkgs.nixlore.dev> <180737.rc922469406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180737#discussion_r923173543
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/p4est/default.nix b/pkgs/development/libraries/science/math/p4est/default.nix
> @@ -31,8 +31,10 @@ stdenv.mkDerivation {
> [...]
>    '';
> -  preConfigure = ''
> +  preAutoreconf = ''
>      echo "2.8.0" > .tarball-version
> +  '';
> +  preConfigure = ''
>      ${if mpiSupport then "unset CC" else ""}
>    '';

Done in a separate commit 46ec855
