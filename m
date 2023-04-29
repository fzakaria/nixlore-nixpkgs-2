From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: fix reproducibility
Date: Sat, 29 Apr 2023 13:18:00 +0000
Message-ID: <214454.rc1181077655@nixpkgs.nixlore.dev>
In-Reply-To: <214454.patch.ac35d7ea860d@nixpkgs.nixlore.dev>
References: <214454@nixpkgs.nixlore.dev> <214454.patch.ac35d7ea860d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214454#discussion_r1181077655
X-GitHub-Login: RaitoBezarius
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

What does it mean to have this situation? (a comment here would help reading what happens)
