From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Fri, 25 Aug 2023 14:55:51 +0000
Message-ID: <240498.rc1305772996@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1304382151@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1304382151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1305772996
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -10,60 +11,92 @@ in
> [...]
>      ];
>      # libcuda needs to be resolved during runtime
> -    autoPatchelfIgnoreMissingDeps = true;
> +    autoPatchelfIgnoreMissingDeps =
> +      ["libcuda.so.1"]
> +      # From 12.0 and on, libcufile depends on itself for some reason.
> +      ++ lib.optionals (cudaVersionAtLeast "12.0") [
> +        "libcufile.so.0"

Yes, that’s correct :/

any ideas how to better troubleshoot that or find out ahead of time how to generate these overrides? We could include them as a pass in the CUDA-redist-find-features script.
