From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: init 2.7.1; migrate to cudaPackages
Date: Fri, 24 Feb 2023 19:04:26 +0000
Message-ID: <217410.rc1117502316@nixpkgs.nixlore.dev>
In-Reply-To: <217410.patch.434c3ea46cf5@nixpkgs.nixlore.dev>
References: <217410@nixpkgs.nixlore.dev> <217410.patch.434c3ea46cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217410#discussion_r1117502316
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -0,0 +1,160 @@
> [...]
> +  ] ++ lists.optionals rocmSupport [
> +    "-DCMAKE_C_COMPILER=${hip}/bin/hipcc"
> +    "-DCMAKE_CXX_COMPILER=${hip}/bin/hipcc"
> +    "-DMAGMA_ENABLE_HIP=ON"
> +  ];
> +
> +  preConfigure = ''
> +    # NOTE: We must set GPU_TARGET in preConfigure in this way because it may contain spaces.

please move comments out of strings so that they don't affect the derivation hashes
