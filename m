From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Thu, 04 Aug 2022 11:54:25 +0000
Message-ID: <185124.rc937691610@nixpkgs.nixlore.dev>
In-Reply-To: <185124.rc937672365@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev> <185124.rc937672365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#discussion_r937691610
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -56,60 +56,62 @@ let
> [...]
>    # https://github.com/apache/arrow/blob/apache-arrow-8.0.0/cpp/thirdparty/versions.txt
>  
>    ${if enableJemalloc then "ARROW_JEMALLOC_URL" else null} = fetchurl {
> -    url = "https://github.com/jemalloc/jemalloc/releases/download/5.2.1/jemalloc-5.2.1.tar.bz2";
> -    hash = "sha256-NDMOXOJ2CZ4uiVDZM121qHVomkxqVnUe87HYxTf4h/Y=";
> +    url = "https://github.com/jemalloc/jemalloc/releases/download/5.3.0/jemalloc-5.3.0.tar.bz2";
> +    hash = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";
>    };

Ah it looks like arrow use custom flags and a custom prefix for jemalloc and custom flags for mimalloc, so we can't use the system versions even if they match.
