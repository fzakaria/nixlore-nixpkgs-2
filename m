From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 30 Jan 2023 10:14:03 +0000
Message-ID: <210685.rc1090420554@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1089813727@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1089813727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1090420554
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
> @@ -0,0 +1,163 @@
> [...]
> +    "requiredJuliaPackages"
> +  ];
> +
> +in stdenv.mkDerivation ({
> +  packageName = "${fullPkgName}";
> +  # The name of the package ends up being
> +  # "julia-version-package-version"
> +  name = "${julia.pname}-${julia.version}-${fullPkgName}";

@fedeinthemix I think this is also necessary because in the current state 'fullPkgName' is undefined.
