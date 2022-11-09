From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: 5.3.0 -> 5.3.1 & aggregate
Date: Wed, 09 Nov 2022 17:23:34 +0000
Message-ID: <198770.rc1018220945@nixpkgs.nixlore.dev>
In-Reply-To: <198770.rc1017679686@nixpkgs.nixlore.dev>
References: <198770@nixpkgs.nixlore.dev> <198770.rc1017679686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198770#discussion_r1018220945
X-GitHub-Login: Madouura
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

That's a good idea, I'll add it to a TODO list in the tracking issue.
If for some reason ``hipsparse`` begins using different matricies, as long as some of them are the same we can still do this as well.
