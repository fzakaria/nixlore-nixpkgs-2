From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: download dev deps for git deps with install scripts
Date: Thu, 29 Dec 2022 18:37:06 +0000
Message-ID: <206476.rc1059099186@nixpkgs.nixlore.dev>
In-Reply-To: <206476.rc1058689383@nixpkgs.nixlore.dev>
References: <206476@nixpkgs.nixlore.dev> <206476.rc1058689383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206476#discussion_r1059099186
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

Ah that's what you meant. Well they should always be resolved to `git+[proto]` so I don't think we need to worry about that
