From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sun, 02 May 2021 13:33:49 +0000
Message-ID: <121407.rc624696091@nixpkgs.nixlore.dev>
In-Reply-To: <121407.rc624681349@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.rc624681349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624696091
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,209 @@
> [...]
> +        # haskell packages maintained by @peti
> +        # imported from the old hydra jobset
> +        jobs.haskellPackages.hopenssl
> +        jobs.haskellPackages.hsemail
> +        jobs.haskellPackages.hsyslog
> +      ];
> +    };
> +    maintained = pkgs.releaseTools.aggregate {

We talked about this shortly in our meeting today:

This is an aggregate job that contains all Haskell packages that have maintainer.  If one of these packages is not building, then we should mark the package as `broken` and leave the maintainer as-is.  We also need to ping them on the PR for the `haskell-updates` branch so that they have time to fix the problem.  

We agreed that we need to give the maintainers at least 7 days to fix their packages before we mark them broken and merge `haskell-updates` into `master`.
