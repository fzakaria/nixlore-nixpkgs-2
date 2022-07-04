From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list cmakeFlags
Date: Mon, 04 Jul 2022 12:10:35 +0000
Message-ID: <180067.rc912940874@nixpkgs.nixlore.dev>
In-Reply-To: <180067.rc912884032@nixpkgs.nixlore.dev>
References: <180067@nixpkgs.nixlore.dev> <180067.rc912884032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180067#discussion_r912940874
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -330,6 +330,26 @@ else let
> [...]
> +        ++ optionals (stdenv.hostPlatform.isDarwin)
> +          [ "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}" ]
> +        ++ optionals (stdenv.buildPlatform.uname.system != null)
> +          [ "-DCMAKE_HOST_SYSTEM_NAME=${stdenv.buildPlatform.uname.system}" ]
> +        ++ optionals (stdenv.buildPlatform.uname.processor != null)
> +          [ "-DCMAKE_HOST_SYSTEM_PROCESSOR=${stdenv.buildPlatform.uname.processor}" ]
> +        ++ optionals (stdenv.buildPlatform.uname.release != null)
> +          [ "-DCMAKE_HOST_SYSTEM_VERSION=${stdenv.buildPlatform.uname.release}" ]

switched it to be more compact
