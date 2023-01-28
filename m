From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:25:08 +0000
Message-ID: <210685.rc1089816444@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089816444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/julia-packages.nix b/pkgs/top-level/julia-packages.nix
> @@ -0,0 +1,60 @@
> [...]
> +    computeJuliaArtifacts = jpkgs: lib.filter (p: p.isJuliaArtifact or false) jpkgs;
> +
> +    # The pname must correspond to the name 'PkgName' of the package
> +    # as used in the Julia command "using PkgName".
> +    # The content of '../development/julia-modules/default.nix' is generated
> +    # with 'julia2nix'.
> +    juliaPkgsList = callPackage ../development/julia-modules {
> +      inherit juliaPkgs pkgs lib;

```suggestion
      inherit juliaPkgs;
```
