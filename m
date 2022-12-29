From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: download dev deps for git deps with install scripts
Date: Thu, 29 Dec 2022 14:28:18 +0000
Message-ID: <206476.rc1058983575@nixpkgs.nixlore.dev>
In-Reply-To: <206476.rc1058689383@nixpkgs.nixlore.dev>
References: <206476@nixpkgs.nixlore.dev> <206476.rc1058689383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206476#discussion_r1058983575
X-GitHub-Login: lilyinstarlight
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

Looks good now!

If you're asking whether we care to support arbitrary git URLs, I don't think so until someone brings it up as problem. I feel it's unlikely to ever come up, so there's no real reason to implement it until there is an actual need
