From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Sat, 21 Oct 2023 16:35:15 +0000
Message-ID: <176950.rc1367758181@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc1212184014@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc1212184014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1367758181
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab-fetch-private.nix b/nixos/tests/gitlab-fetch-private.nix
> @@ -0,0 +1,374 @@
> [...]
> +
> +      # The fetchers don't honor the OS trusted CAs as this would be impure.
> +      # To make it accept our custom (self-signed) CA, it must be added to cacert.
> +      #
> +      # Fetch as if the repo was public. This must fail.
> +      fetchAsPublic = pkgs.writeText "fetch-as-public.nix" ''
> +        let
> +          pkgs = import <nixpkgs> {};

I tried with nix (2.13.5) and nixUnstable (2.15.2) and nix from master branch (2.17.1) and set `useNixStoreImage=false`. I also tried with and without `invalidateFetcherByDrvHash`, but still get `error: path '/nix/store/s1bf24apdvm6pj79bxibyymvrzhy3bmk-source' is not valid`.
