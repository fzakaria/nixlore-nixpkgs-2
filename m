From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update cudatoolkit (11.3/11.4), cuddn and cutensor
Date: Thu, 30 Sep 2021 02:23:32 +0000
Message-ID: <137553.rc719009482@nixpkgs.nixlore.dev>
In-Reply-To: <137553.rc718191210@nixpkgs.nixlore.dev>
References: <137553@nixpkgs.nixlore.dev> <137553.rc718191210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137553#discussion_r719009482
X-GitHub-Login: samuela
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

Ok, I'm a little confused, but I also haven't poked around with this code much so I trust your judgement.
