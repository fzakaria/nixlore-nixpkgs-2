From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:11:20 +0000
Message-ID: <210685.rc1089813727@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089813727
X-GitHub-Login: SuperSandro2000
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

```suggestion
  pname = "${julia.pname}-${julia.version}-${attrs.pname}-${attrs.version}";
  inherit (attrs) pname version;
```
Otherwise we do not have the expected pname+version every new derivation should have.
