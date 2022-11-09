From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: 5.3.0 -> 5.3.1 & aggregate
Date: Wed, 09 Nov 2022 09:27:28 +0000
Message-ID: <198770.rc1017679686@nixpkgs.nixlore.dev>
In-Reply-To: <198770.patch.cc0fd062063e@nixpkgs.nixlore.dev>
References: <198770@nixpkgs.nixlore.dev> <198770.patch.cc0fd062063e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198770#discussion_r1017679686
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocsparse/default.nix b/pkgs/development/libraries/rocsparse/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +assert (buildTests || buildBenchmarks) -> python3Packages != null;
> +
> +let
> +  matrices = lib.optionalAttrs (buildTests || buildBenchmarks) import ./deps.nix {
> +    inherit fetchzip;
> +    mirror1 = "https://sparse.tamu.edu/MM";
> +    mirror2 = "https://www.cise.ufl.edu/research/sparse/MM";
> +  };

Are these the same as in `hipsparse/deps.nix`?
Maybe you could add them as `rocsparse.passthrough.matrices` and import them in `hipsparse` instead of duplicating them?
