From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prefetch-npm-deps: detect and error out when generating an empty cache
Date: Wed, 22 Nov 2023 19:05:59 +0000
Message-ID: <243458.rc1402591112@nixpkgs.nixlore.dev>
In-Reply-To: <243458.patch.ec51a56dfc26@nixpkgs.nixlore.dev>
References: <243458@nixpkgs.nixlore.dev> <243458.patch.ec51a56dfc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243458#discussion_r1402591112
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
> @@ -25,6 +29,10 @@ pub fn lockfile(content: &str, force_git_deps: bool) -> anyhow::Result<Vec<Packa
>          })
>          .collect::<anyhow::Result<Vec<_>>>()?;
> 
> +    if packages.is_empty() && !force_empty_cache {
> +        bail!("No cacheable dependencies were found. Please inspect the upstream `package-lock.json` file and ensure that all required remote dependencies have `resolved` URLs and `integrity` hashes. If this is intentional and you would like to generate an empty cache anyways, set `forceEmptyCache = true`.");

maybe a note here, what to do when not every remote dependency has `resolved` and `integrity` fields, would be good? e.g. tell upstream to fully regenerate the lockfile or link to an issue
