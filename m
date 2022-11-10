From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Thu, 10 Nov 2022 17:03:20 +0000
Message-ID: <200470.rc1019400456@nixpkgs.nixlore.dev>
In-Reply-To: <200470.patch.6d154cd2744d@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev> <200470.patch.6d154cd2744d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#discussion_r1019400456
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -71,9 +90,14 @@ fn to_new_packages(
> [...]
> -                    package.resolved.as_deref().map(Url::parse).transpose()?
> +                    package
> +                        .resolved
> +                        .as_deref()
> +                        .map(Url::parse)
> +                        .transpose()?
> +                        .map(UrlOrString::from)
>                  },

Nit: I'm not sure, but wonder if the code can read clearer using the `UrlOrString` trick for version and resolved.
