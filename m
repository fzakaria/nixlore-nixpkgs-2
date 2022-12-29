From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: download dev deps for git deps with install scripts
Date: Thu, 29 Dec 2022 05:25:53 +0000
Message-ID: <206476.rc1058734947@nixpkgs.nixlore.dev>
In-Reply-To: <206476.rc1058689383@nixpkgs.nixlore.dev>
References: <206476@nixpkgs.nixlore.dev> <206476.rc1058689383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206476#discussion_r1058734947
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

The main issue with this is then deciding what's a registry dep and what's not. I fixed this by no longer checking if something is a Git dep if their scheme is `http` or `https`, as `hosted-git-info` does. (Do we even care about this case?)
