From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Thu, 10 Nov 2022 17:03:55 +0000
Message-ID: <200470.rc1019401104@nixpkgs.nixlore.dev>
In-Reply-To: <200470.patch.6d154cd2744d@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev> <200470.patch.6d154cd2744d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#discussion_r1019401104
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
