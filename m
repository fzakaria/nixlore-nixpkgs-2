From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Thu, 10 Nov 2022 09:26:56 +0000
Message-ID: <200475.rc1018844085@nixpkgs.nixlore.dev>
In-Reply-To: <200475.r1175220526@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev> <200475.r1175220526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#discussion_r1018844085
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -255,13 +279,23 @@ fn main() -> anyhow::Result<()> {
> [...]
> +                || package
> +                    .resolved
> +                    .as_ref()
> +                    .map(|r| matches!(r, UrlOrString::String(_)))
> +                    .unwrap_or_default()
> +            {
>                  return Ok::<_, anyhow::Error>(());
>              }

Nit: I think this could read better if pulled out into two separate filter calls, one that filters out empty dependencies and one that filters out non-URL `resolved`. The latter one, in particular, I think is slicker reversing the conditional, something like:
```
.filter(|(_, package)| matches!(package.resolved, Some(UrlOrString::Url(_))))
```
