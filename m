From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Wed, 04 Jan 2023 17:39:56 +0000
Message-ID: <208379.rc1061734787@nixpkgs.nixlore.dev>
In-Reply-To: <208379.rc1061347655@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev> <208379.rc1061347655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#discussion_r1061734787
X-GitHub-Login: fedeinthemix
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

I tried to use a single argument first and hit an infinite recursion problem. The packages refer to each other before they are defined. The trick to make it work in a lazy language is to build a fix point, a widely exploited trick in nix. However, if you try to process them, then the evaluation doesn't stop. My solution was to separate the lists so as not having to use them before they get defined. It may be possible to use a single argument, but at the moment I don't know how to do it.
