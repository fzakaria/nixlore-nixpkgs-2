From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: unstable-2022-12-30 -> 2.1
Date: Tue, 13 Feb 2024 16:28:27 +0000
Message-ID: <256126.rc1488200829@nixpkgs.nixlore.dev>
In-Reply-To: <256126.patch.c5f2f03426be@nixpkgs.nixlore.dev>
References: <256126@nixpkgs.nixlore.dev> <256126.patch.c5f2f03426be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256126#discussion_r1488200829
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lemon-graph/default.nix b/pkgs/development/libraries/lemon-graph/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>    # error: no viable conversion from ...
>    doCheck = !stdenv.isDarwin;
>  
> +  # error: ISO C++17 does not allow 'register' storage class specifier
> +  postPatch = ''
> +    find . -type f -exec sed -i -e 's/register //g' {} +
> +  '';
> +

This feels fragile, we shall author a patch instead. openmvg already did this with their vendored copy: https://github.com/openMVG/openMVG/commit/36bb015f147f98a8dc7832a5a708dba71884e40c
