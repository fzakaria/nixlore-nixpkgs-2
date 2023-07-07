From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Fri, 07 Jul 2023 13:23:10 +0000
Message-ID: <235226.rc1255818166@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1240595982@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1240595982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1255818166
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    libiconv
> +  ] ++ lib.optionals cudaSupport [
> +    (cudatoolkit.override { backendStdenv = stdenv; })
> +  ];
> +
> +  env = {
> +    CUDAHOSTCXX = "${stdenv.cc}/bin/clang";

Btw, if you'd like to prevent cudatoolkit/cuda_nvcc from exporting CUDAHOSTCXX&c, you should be able to use `dontSetupCUDAToolkitCompilers = true` once https://github.com/NixOS/nixpkgs/pull/233581/files#diff-412326f1eb2e17a306d14d70da7fe2423b4f244aa3c9c81d13f1bb1cf3be084bR20 is merged
