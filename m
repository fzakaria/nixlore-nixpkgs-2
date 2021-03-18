From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vowpal-wabbit: init at 8.9.2
Date: Thu, 18 Mar 2021 20:23:59 +0000
Message-ID: <116645.rc597216909@nixpkgs.nixlore.dev>
In-Reply-To: <116645.patch.0cb42bf343b6@nixpkgs.nixlore.dev>
References: <116645@nixpkgs.nixlore.dev> <116645.patch.0cb42bf343b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116645#discussion_r597216909
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "Machine learning system focused on online reinforcement learning";
> +    longDescription = ''
> +      Machine learning system which pushes the frontier of machine learning with techniques such as online,
> +      hashing, allreduce, reductions, learning2search, active, and interactive and reinforcement learning
> +    '';
> +    homepage = "https://github.com/VowpalWabbit/vowpal_wabbit/";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ jackgerrits ];

This needs a `platforms` entry, otherwise it won't be built by Hydra (and thus won't be able to be substituted).

I'd also set `broken = stdenv.isAarch64 || stdenv.isAarch32;`.
