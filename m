From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update rebuild amount
Date: Fri, 24 Sep 2021 07:52:47 +0000
Message-ID: <137695.rc715395074@nixpkgs.nixlore.dev>
In-Reply-To: <137695.patch.eb8cae5a8c8c@nixpkgs.nixlore.dev>
References: <137695@nixpkgs.nixlore.dev> <137695.patch.eb8cae5a8c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137695#discussion_r715395074
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/rebuild-amount.sh b/maintainers/scripts/rebuild-amount.sh
> @@ -4,123 +4,130 @@ set -e
> [...]
> 
>  # A slightly hacky way to get the config.
>  parallel="$(echo 'config.rebuild-amount.parallel or false' | nix-repl . 2>/dev/null \
> -			| grep -v '^\(nix-repl.*\)\?$' | tail -n 1 || true)"
> +            | grep -v '^\(nix-repl.*\)\?$' | tail -n 1 || true)"
> 
> -echo "Estimating rebuild amount by counting changed Hydra jobs."
> +echo "Estimating rebuild amount by counting changed Hydra jobs (parallel=$parallel)."

```suggestion
echo "Estimating rebuild amount by counting changed Hydra jobs (parallel=${parallel:-unset})."
```
I think this is a bit more descriptive when parallel is not set in the config, than `(parallel=)`
