From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: download dev deps for git deps with install scripts
Date: Sun, 23 Apr 2023 13:54:25 +0000
Message-ID: <206476.rc1174585835@nixpkgs.nixlore.dev>
In-Reply-To: <206476.patch.e1d64c19411e@nixpkgs.nixlore.dev>
References: <206476@nixpkgs.nixlore.dev> <206476.patch.e1d64c19411e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206476#discussion_r1174585835
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
> @@ -0,0 +1,370 @@
> [...]
> +                    Url::parse(&format!(
> +                        "https://bitbucket.org/{user}/{project}/get/{commit}.tar.gz"
> +                    ))
> +                    .ok()?,
> +                )
> +            }
> +            "gitlab.com" => {
> +                /* let path = &url.path()[1..];

Is this code supposed to stay commented?
