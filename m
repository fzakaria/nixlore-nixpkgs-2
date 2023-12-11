From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 11 Dec 2023 14:37:21 +0000
Message-ID: <225513.rc1422555745@nixpkgs.nixlore.dev>
In-Reply-To: <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1422555745
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -0,0 +1,193 @@
> [...]
> +  # a dummy Git repository, as Julia expects. Format the results as a YAML map from
> +  # dependency UUID -> Nix store location:
> +  # {
> +  #   "77ba4419-2d1f-58cd-9bb1-8ffee604a2e3":"/nix/store/...-NaNMath.jl-0877504",
> +  #   ...
> +  # }
> +  # This is also the point where we apply the packageOverrides.
> +  dependencyUuidToInfo = import dependencies { inherit fetchgit; };

Beware, this causes IFD (import from derivation) which is not allowed in hydra (and to some extent, not allowed in nixpkgs). Can we pre-generate the whole nix file containing all julia packages and vendor that in nixpkgs instead, like what we've being doing with other language ecosystems.?
