From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: fix reproducibility
Date: Sat, 29 Apr 2023 21:28:10 +0000
Message-ID: <214454.rc1181130585@nixpkgs.nixlore.dev>
In-Reply-To: <214454.rc1181077655@nixpkgs.nixlore.dev>
References: <214454@nixpkgs.nixlore.dev> <214454.rc1181077655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214454#discussion_r1181130585
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -1,67 +1,169 @@
> [...]
> +                                .ok_or_else(|| anyhow!("package isn't a map"))?
> +                                .remove("integrity");
> +                        } else if let Some(cache_hashes) = cache {
> +                            let cache_hash = cache_hashes
> +                                .get(resolved)
> +                                .expect("dependency should have a hash");
> +
> +                            if integrity != cache_hash {

A dependency with the same resolved URL can have different hash types in different locations of the same package-lock.json file (e.g. sha1 and sha512) since for transitive upstream dependencies, it just imports whatever hash type was in their lockfile iirc (which is dumb it doesn't canonicalize resolved URL -> integrity hash but whatever, it's npm)

It's a problem because when npm goes to look up the URL + integrity hash in the cacache that we use in the fetcher, it won't find it if it's not the same hash type/value

I'll add a comment
