From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Wed, 04 Jan 2023 10:37:47 +0000
Message-ID: <208379.rc1061347655@nixpkgs.nixlore.dev>
In-Reply-To: <208379.patch.8918dcc7e90e@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev> <208379.patch.8918dcc7e90e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#discussion_r1061347655
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/with-packages.nix b/pkgs/development/compilers/julia/with-packages.nix
> @@ -0,0 +1,68 @@
> [...]
> +let juliaPackages = lib.recurseIntoAttrs
> +      (callPackage ../../../top-level/julia-packages.nix { inherit julia; }).pkgs;
> +
> +    withPackages = nix: upstream:
> +      let nixPackages = (nix juliaPackages);
> +          upstreamPackages = (packagesFromUpstream upstreamPkgsList);
> +
> +          packagesFromUpstream = ps: builtins.map (p: upstreamPkgs."${p.pname}") ps;

Is there a reason to handle this using two arguments, instead of checking whether the package is an element of the definitions in nix and if not call juliaPackages.juliaPackagesFromList or export juliaPackages.juliaPackagesFromList and make it more similar to python where it is possible to call `python3.withPackages (p: [ (python3Packages.buildPythonPackage) ]`
such that the function call would look more like
`julia.withPackages (p: [ p.Plots ] ++ (juliaPackages.juliaPackagesFromList (import ./packagelist.nix ...)))`.
But someone more experienced with nix package standards might be better to judge this.
