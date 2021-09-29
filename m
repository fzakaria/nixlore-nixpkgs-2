From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update cudatoolkit (11.3/11.4), cuddn and cutensor
Date: Wed, 29 Sep 2021 21:34:23 +0000
Message-ID: <137553.rc718901819@nixpkgs.nixlore.dev>
In-Reply-To: <137553.rc718191210@nixpkgs.nixlore.dev>
References: <137553@nixpkgs.nixlore.dev> <137553.rc718191210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137553#discussion_r718901819
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cutensor/default.nix b/pkgs/development/libraries/science/math/cutensor/default.nix
> @@ -14,8 +14,12 @@ rec {
> [...]
>  
>    cutensor_cudatoolkit_10_2 = cutensor_cudatoolkit_10_1.override {
> +    version = "1.3.1.3";
>      libPath = "lib/10.2";
>      cudatoolkit = cudatoolkit_10_2;
> +    # 1.3.1 is compatible with CUDA 11.0, 11.1, and 11.2:
> +    # ephemeral doc at https://developer.nvidia.com/cutensor/downloads
> +    sha256 = "sha256-mNlVnabB2IC3HnYY0mb06RLqQzDxN9ePGVeBy3hkBC8=";

We would typically bump cutensor globally, but cutensor 1.3 drops support for 10.1 so we had to keep 10.1 as-is and bump only 10.2 onward: https://github.com/NixOS/nixpkgs/pull/137553#discussion_r716916285
