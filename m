From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: download dev deps for git deps with install scripts
Date: Thu, 29 Dec 2022 18:33:37 +0000
Message-ID: <206476.rc1059097860@nixpkgs.nixlore.dev>
In-Reply-To: <206476.rc1058689383@nixpkgs.nixlore.dev>
References: <206476@nixpkgs.nixlore.dev> <206476.rc1058689383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206476#discussion_r1059097860
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
> @@ -0,0 +1,364 @@
> [...]
> +                Some(
> +                    Url::parse(&format!(
> +                        "https://git.sr.ht/{user}/{project}/archive/{commit}.tar.gz"
> +                    ))
> +                    .ok()?,
> +                )
> +            }
> +            _ => None,

> If you're asking whether we care to support arbitrary git URLs, I don't think so until someone brings it up as problem. I feel it's unlikely to ever come up, so there's no real reason to implement it until there is an actual need

It's impossible to do so with how npm implements it.

What I mean is if we should support URLs in the lockfile that look like `https://github.com/foo/bar`, when, as far as I know, they should always get resolved to `git+` protocols. (Look at the protocols we filter for in the old and new impl.)
