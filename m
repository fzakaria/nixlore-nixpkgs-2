From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: enable static build
Date: Sat, 16 Jul 2022 18:51:08 +0000
Message-ID: <181754.rc922710027@nixpkgs.nixlore.dev>
In-Reply-To: <181754.rc922709936@nixpkgs.nixlore.dev>
References: <181754@nixpkgs.nixlore.dev> <181754.rc922709936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181754#discussion_r922710027
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -29,6 +30,11 @@ stdenv.mkDerivation rec {
>      "-DTHREADSAFE=ON"
>      "-DUSE_HTTP_PARSER=system"
>      "-DUSE_SSH=ON"
> +  ] ++ [
> +    (if static
> +      then "-DBUILD_SHARED_LIBS=OFF"
> +    else
> +      "-DBUILD_SHARED_LIBS=ON")

Wow, cool. Thank you :)
