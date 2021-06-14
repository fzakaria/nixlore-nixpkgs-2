From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Mon, 14 Jun 2021 14:57:57 +0000
Message-ID: <120525.rc651026247@nixpkgs.nixlore.dev>
In-Reply-To: <120525.patch.e76cb06a99d2@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.patch.e76cb06a99d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r651026247
X-GitHub-Login: SuperSandro2000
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

```suggestion
  sourceRoot = "src/build";
```
Do you think that would work? Otherwise please use makeFlags.
