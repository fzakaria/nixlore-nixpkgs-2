From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 11 Dec 2023 14:38:12 +0000
Message-ID: <225513.rc1422556817@nixpkgs.nixlore.dev>
In-Reply-To: <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1422556817
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -0,0 +1,193 @@
> [...]
> +      "${juliaWrapped}/bin/julia" \
> +      "${if lib.versionAtLeast julia.version "1.7" then ./extract_artifacts.jl else ./extract_artifacts_16.jl}" \
> +      '${lib.generators.toJSON {} (import ./extra-libs.nix)}' \
> +      "$out"
> +  '';
> +
> +  # Import the artifacts Nix to build Overrides.toml (IFD)
> +  artifacts = import artifactsNix { inherit lib fetchurl pkgs glibc stdenv; };

The same (IFD) applies here.
