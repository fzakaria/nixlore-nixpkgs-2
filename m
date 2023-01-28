From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:12:51 +0000
Message-ID: <210685.rc1089813842@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089813842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
> @@ -0,0 +1,163 @@
> [...]
> +# Build an individual package
> +{ fullPkgName ? "${attrs.pname}-${attrs.version}"
> +
> +, src
> +
> +, dontPatch ? false
> +, patches ? []
> +, patchPhase ? ""

```suggestion
```
patchPhase should never be overwritten.
