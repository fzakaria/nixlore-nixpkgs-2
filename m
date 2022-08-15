From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsactftool: init at unstable-2022-07-28
Date: Mon, 15 Aug 2022 13:03:43 +0000
Message-ID: <184550.rc945705887@nixpkgs.nixlore.dev>
In-Reply-To: <184550.rc939559066@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev> <184550.rc939559066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550#discussion_r945705887
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/msieve/default.nix b/pkgs/applications/science/math/msieve/default.nix
> @@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
>      sha256 = "1d1vv7j4rh3nnxsmvafi73qy7lw7n3akjlm5pjl3m936yapvmz65";
>    };
>  
> +  patches = [
> +    # Disable inline assembly optimisations that fail to compile on i686-linux
> +    ./disable-i686-assembly.patch
> +  ];
> +

Turns out this is a nix issue. The i686-linux build environment doesn't support SIMD instructions for compatibility reasons
