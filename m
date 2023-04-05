From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: Introduce overrides
Date: Wed, 05 Apr 2023 18:55:04 +0000
Message-ID: <224845.rc1158900355@nixpkgs.nixlore.dev>
In-Reply-To: <224845.patch.da35fafa08de@nixpkgs.nixlore.dev>
References: <224845@nixpkgs.nixlore.dev> <224845.patch.da35fafa08de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224845#discussion_r1158900355
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -1,2 +1,46 @@
> [...]
> +  addToBuildInputsWithPkgConfig = pkg: old:
> +    (addToBuildInputs pkg old) // {
> +      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.pkg-config ];
> +    };
> +in {
> +  breadline = addToBuildInputs pkgs.readline;
> +  cmark = addToBuildInputs pkgs.cmark;
> +  epoxy = addToBuildInputsWithPkgConfig pkgs.epoxy;

```suggestion
  epoxy = addToBuildInputsWithPkgConfig pkgs.libepoxy;
```
