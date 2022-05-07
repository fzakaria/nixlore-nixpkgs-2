From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 17:58:27 +0000
Message-ID: <171959.rc867378191@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867378191
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -146,7 +154,8 @@ stdenv.mkDerivation rec {
>      crc32c
>      curl
>      google-cloud-cpp
> -  ];
> +    nlohmann_json
> +  ] ++ lib.optionals enableCuda [ cudaPackages.cudatoolkit ];

We're trying to migrate folks off of cudatoolkit and onto the individual "redist" packages atm, eg. `cudaPackages.cuda_cudart`, etc. So it would be highly preferable to go that route instead of using `cudatoolkit`. You can find the full list of packages [here](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=cudapackages).

If you run into any trouble don't hesitate to reach out to @NixOS/cuda-maintainers for assistance!
