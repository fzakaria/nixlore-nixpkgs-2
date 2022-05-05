From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Thu, 05 May 2022 23:02:11 +0000
Message-ID: <147486.rc866373653@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r866373653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -155,9 +159,13 @@ stdenv.mkDerivation rec {
> [...]
> -  ++ lib.optionals stdenv.isDarwin [ argp-standalone memorymappingHook ]
> -  # slurm is not available for Darwin; if it is, un-optional this.
> -  ++ lib.optional (!stdenv.isDarwin) [ slurm ];
> +    ++ lib.optionals stdenv.isDarwin [
> +      argp-standalone
> +      memorymappingHook
> +    ]
> +    # slurm is not available for Darwin; if it is, un-optional this.

```suggestion
    # slurm is not available for Darwin; when it is remove the condition
```
