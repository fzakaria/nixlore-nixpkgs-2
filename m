From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Mon, 14 Jun 2021 16:51:17 +0000
Message-ID: <120525.rc651115282@nixpkgs.nixlore.dev>
In-Reply-To: <120525.rc651026247@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.rc651026247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r651115282
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gurobi/default.nix b/pkgs/applications/science/math/gurobi/default.nix
> @@ -1,35 +1,30 @@
> [...]
>    strictDeps = true;
>  
>    buildPhase = ''
> -    cd src/build
> -    make
> -    cd ../..
> +    make --directory=src/build $makeFlags
>    '';

I think that would have complicated the install phase, so I went with the alternative. (Had misunderstood you about `makeFlags` earlier!)
