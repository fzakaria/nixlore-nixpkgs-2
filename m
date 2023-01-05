From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Thu, 05 Jan 2023 10:39:12 +0000
Message-ID: <208379.rc1062334584@nixpkgs.nixlore.dev>
In-Reply-To: <208379.rc1061347655@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev> <208379.rc1061347655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#discussion_r1062334584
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

I don't have an idea either, maybe someone more experienced like @SuperSandro2000 or @bennofs could give an opinion.
