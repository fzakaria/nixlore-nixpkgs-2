From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] spatialite_tools: enable on darwin, fix cross-compilation
Date: Sun, 18 Sep 2022 12:10:44 +0000
Message-ID: <191706.rc973710947@nixpkgs.nixlore.dev>
In-Reply-To: <191706.patch.0b8725c72853@nixpkgs.nixlore.dev>
References: <191706@nixpkgs.nixlore.dev> <191706.patch.0b8725c72853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191706#discussion_r973710947
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialite/default.nix b/pkgs/development/libraries/libspatialite/default.nix
> @@ -49,13 +49,15 @@ stdenv.mkDerivation rec {
> [...]
>    # - check_drop_rename
> -  # - check_get_normal_zoom_extension_load
>    doCheck = false;
>  
> +  preCheck = ''
> +    export LD_LIBRARY_PATH=$(pwd)/src/.libs
> +    export DYLD_LIBRARY_PATH=$(pwd)/src/.libs
> +  '';

Does this signal an intention to enable the tests?
