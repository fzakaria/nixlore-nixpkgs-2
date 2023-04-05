From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: Introduce overrides
Date: Wed, 05 Apr 2023 20:47:01 +0000
Message-ID: <224845.rc1159008132@nixpkgs.nixlore.dev>
In-Reply-To: <224845.patch.da35fafa08de@nixpkgs.nixlore.dev>
References: <224845@nixpkgs.nixlore.dev> <224845.patch.da35fafa08de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224845#discussion_r1159008132
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -1,2 +1,56 @@
> [...]
> +  zstd = addToBuildInputs pkgs.zstd;
> +
> +  cairo = old:
> +    (addToBuildInputsWithPkgConfig pkgs.cairo old) // {
> +      # missing dependency declaration in egg
> +      propagatedBuildInputs = (old.propagatedBuildInputs or [ ])
> +        ++ (with chickenEggs; [ srfi-1 srfi-13 ]);
> +    };

```suggestion
  cairo = old:
    (addToBuildInputsWithPkgConfig pkgs.cairo old)
    // (addToPropagatedBuildInputs (with chickenEggs; [ srfi-1 srfi-13 ]) old);
```
