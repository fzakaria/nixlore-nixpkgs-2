From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vowpal-wabbit: init at 8.9.2
Date: Wed, 17 Mar 2021 20:40:09 +0000
Message-ID: <116645.rc596366018@nixpkgs.nixlore.dev>
In-Reply-To: <116645.patch.0cb42bf343b6@nixpkgs.nixlore.dev>
References: <116645@nixpkgs.nixlore.dev> <116645.patch.0cb42bf343b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116645#discussion_r596366018
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildPhase = ''
> +    cmake --build . --target all --parallel $NIX_BUILD_CORES
> +  '';
> +  installPhase = ''
> +    cmake --install .
> +  '';
> +  meta = with lib; {
> +    description = "Machine learning system which pushes the frontier of machine learning with techniques such as online, hashing, allreduce, reductions, learning2search, active, and interactive learning";

This looks much more suited for `meta.longDescription`, AFAIK `meta.description` should be 90 characters or less.
