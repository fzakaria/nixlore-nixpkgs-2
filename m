From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: add jetson support
Date: Fri, 07 Jul 2023 21:07:25 +0000
Message-ID: <242050.rc1256481052@nixpkgs.nixlore.dev>
In-Reply-To: <242050.patch.679ad3d3eb20@nixpkgs.nixlore.dev>
References: <242050@nixpkgs.nixlore.dev> <242050.patch.679ad3d3eb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050#discussion_r1256481052
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -4,21 +4,58 @@
> [...]
> +    manifestAttribute =
> +      if manifestAttribute == null
> +      then systemToManifestAttributeOrDefault "linux-x86_64" system
> +      else manifestAttribute;
> +  };
>  in
> +let
> +  inherit (renames) manifestAttribute;

```suggestion
  manifestAttribute =
    if manifestAttribute == null
    then systemToManifestAttributeOrDefault "linux-x86_64" stdenv.system
    else manifestAttribute;
```

why 2 separate `let ... in` clauses?
