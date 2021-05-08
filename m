From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 0.90 -> 1.4.1
Date: Sat, 08 May 2021 20:34:12 +0000
Message-ID: <122234.rc628793526@nixpkgs.nixlore.dev>
In-Reply-To: <122234.rc628791168@nixpkgs.nixlore.dev>
References: <122234@nixpkgs.nixlore.dev> <122234.rc628791168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122234#discussion_r628793526
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
> @@ -1,44 +1,58 @@
> [...]
> -  cmakeFlags = lib.optionals cudaSupport [ "-DUSE_CUDA=ON" "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc" ]
> -               ++ lib.optional ncclSupport "-DUSE_NCCL=ON";
> +  cmakeFlags = [
> +    "-DGOOGLE_TEST=ON"
> +  ] ++ lib.optionals cudaSupport [ "-DUSE_CUDA=ON" "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc" ]
> +    ++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ];
> +
> +  doCheck = true;

I agree completely :)

But I could see a scenario in the future in which the test suite is having issues, and being able to disable them would be nice; especially for overriding.
