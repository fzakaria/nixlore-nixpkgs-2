From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 06:15:58 +0000
Message-ID: <112262.rc571554891@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571554891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dolfin/default.nix b/pkgs/development/libraries/dolfin/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    "-DDOLFIN_ENABLE_PETSC=OFF"
> +    "-DDOLFIN_ENABLE_SLEPC=OFF"
> +    "-DDOLFIN_ENABLE_TRILINOS=OFF"
> +  ];
> +
> +  installCheckPhase = ''
> +    source $out/share/dolfin/dolfin.conf
> +    make runtests

```suggestion
    make runtests -j$NIX_BUILD_CORES
```
