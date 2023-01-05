From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: download dev deps for git deps with install scripts
Date: Thu, 05 Jan 2023 03:48:43 +0000
Message-ID: <206476.rc1062087587@nixpkgs.nixlore.dev>
In-Reply-To: <206476.rc1058691212@nixpkgs.nixlore.dev>
References: <206476@nixpkgs.nixlore.dev> <206476.rc1058691212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206476#discussion_r1062087587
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

Kind of against noting it in the documentation due to its ability to blow up things (maybe I'm being dumb), but I added it to `buildNpmPackage` + the error message in `prefetch-npm-deps`.

Also: I just realized that we may run into *Git deps with Yarn lockfiles* aaaaaaaaaaaa

I have a solution in mind for this that I'll probably implement after `buildYarnPackage` lands (it's not dependent on it, but I'd rather focus my energy on that first).
