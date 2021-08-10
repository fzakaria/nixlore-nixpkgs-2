From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Tue, 10 Aug 2021 13:22:50 +0000
Message-ID: <133258.rc686013833@nixpkgs.nixlore.dev>
In-Reply-To: <133258.patch.2fef603ef397@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev> <133258.patch.2fef603ef397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#discussion_r686013833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -1,76 +1,114 @@
> [...]
> +
> +      cmake -S. -B. ${builtins.toString cmakeFlags}
> +
> +      runHook postConfigure
> +    '';
> +
> +    # Parallel building messes up Fortran interface compilation
> +    enableParallelBuilding = true;

Why is it then enabled?
