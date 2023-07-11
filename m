From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 11 Jul 2023 16:14:05 +0000
Message-ID: <235226.rc1259966634@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1240595982@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1240595982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1259966634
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

Hello again! You mentioned earlier that

> [Since] nvcc looks for gcc by default [...].

I may be now facing a similar issue with cross-compilation, so I was wondering if you really meant nvcc (rather than cmake, or even findcuda/findcudatoolkit specifically), and if you've got a reference documenting this behaviour?
