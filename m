From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.cuda.cuda-{,library-}sample_*: Init at supported CUDA toolkit versions
Date: Sat, 13 Mar 2021 21:32:56 +0000
Message-ID: <115994.rc593804017@nixpkgs.nixlore.dev>
In-Reply-To: <115994.patch.23f815f12c6c@nixpkgs.nixlore.dev>
References: <115994@nixpkgs.nixlore.dev> <115994.patch.23f815f12c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115994#discussion_r593804017
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cuda/cuda-samples/generic.nix b/pkgs/test/cuda/cuda-samples/generic.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    inherit sha256;
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  propagatedBuildInputs = [ cudatoolkit ];

Why propagated? Shouldn't that be a regular nativeBuildInput?
