From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio: 3.9.0.0 -> 3.9.1.0
Date: Sat, 03 Apr 2021 20:17:56 +0000
Message-ID: <118345.rc606706207@nixpkgs.nixlore.dev>
In-Reply-To: <118345.patch.6242f38c3058@nixpkgs.nixlore.dev>
References: <118345@nixpkgs.nixlore.dev> <118345.patch.6242f38c3058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118345#discussion_r606706207
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -250,6 +248,22 @@ stdenv.mkDerivation rec {
> [...]
> +      "-DLIBCODEC2_HAS_FREEDV_API=ON"
> +      "-DLIBGSM_FOUND=TRUE"
> +      "-DLIBGSM_LIBRARIES=${gsm}/lib/libgsm.so"
> +      "-DLIBGSM_INCLUDE_DIRS=${gsm}/include/gsm"
> +    ]
> +    ++ lib.optionals (hasFeature "volk" features && volk != null) [
> +      "-DENABLE_INTERNAL_VOLK=OFF"
> +    ]

This was copied here from another expression by mistake, please fix it in another PR - For GR3.9 volk is mandatory and it's supported only as an external dependency.
