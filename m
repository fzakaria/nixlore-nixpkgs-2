From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Thu, 10 Nov 2022 09:03:17 +0000
Message-ID: <200475.rc1018818879@nixpkgs.nixlore.dev>
In-Reply-To: <200475.r1175220526@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev> <200475.r1175220526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#discussion_r1018818879
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -71,9 +90,14 @@ fn to_new_packages(
> [...]
>                  } else {
> -                    package.resolved.as_deref().map(Url::parse).transpose()?
> +                    package
> +                        .resolved
> +                        .as_deref()
> +                        .map(Url::parse)
> +                        .transpose()?
> +                        .map(UrlOrString::from)

Nit: I'm not sure, but wonder if the code can read clearer using the `UrlOrString` trick for `version` and `resolved`.
