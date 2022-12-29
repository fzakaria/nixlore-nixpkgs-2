From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: download dev deps for git deps with install scripts
Date: Thu, 29 Dec 2022 02:12:36 +0000
Message-ID: <206476.rc1058690702@nixpkgs.nixlore.dev>
In-Reply-To: <206476.patch.e1d64c19411e@nixpkgs.nixlore.dev>
References: <206476@nixpkgs.nixlore.dev> <206476.patch.e1d64c19411e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206476#discussion_r1058690702
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
> @@ -0,0 +1,364 @@
> [...]
> +            ),
> +            (
> +                "git+ssh://bitbucket.org/foo/bar#branch",
> +                Some("https://bitbucket.org/foo/bar/get/branch.tar.gz")
> +            ),
> +            (
> +                "ssh://git@gitlab.com/foo/bar.git#fix/bug",
> +                Some("https://gitlab.com/foo/bar/repository/archive.tar.gz?ref=fix/bug")

This URL is wrong but it's wrong in the upstream `hosted-git-info` package (see https://github.com/npm/hosted-git-info/pull/109) so idk if we really need to fix it here or not 🤷🏻‍♀️
