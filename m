From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 0.90 -> 1.4.1
Date: Sat, 08 May 2021 20:16:11 +0000
Message-ID: <122234.rc628791896@nixpkgs.nixlore.dev>
In-Reply-To: <122234.rc628791168@nixpkgs.nixlore.dev>
References: <122234@nixpkgs.nixlore.dev> <122234.rc628791168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122234#discussion_r628791896
X-GitHub-Login: rmcgibbo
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

Is that the standard for C++-y packages? I wasn't sure. I don't think these tests are _really_ necessary, but in "python land" I usually try to turn on tests when cleaning up a package, if they're currently off. I was trying to do the same here.
