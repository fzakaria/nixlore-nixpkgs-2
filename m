From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: download dev deps for git deps with install scripts
Date: Thu, 29 Dec 2022 05:26:07 +0000
Message-ID: <206476.rc1058735005@nixpkgs.nixlore.dev>
In-Reply-To: <206476.rc1058691212@nixpkgs.nixlore.dev>
References: <206476@nixpkgs.nixlore.dev> <206476.rc1058691212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206476#discussion_r1058735005
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -36,11 +36,12 @@
> [...]
> +        makeTest = { name, src, hash, forceGitDeps ? false }: testers.invalidateFetcherByDrvHash fetchNpmDeps
> +          ({
> +            inherit name hash;
>  
> -          src = makeTestSrc { inherit name src; };
> -        };
> +            src = makeTestSrc { inherit name src; };
> +          } // lib.optionalAttrs forceGitDeps { I_LOVE_JS = true; });

Fixed, except docs.
