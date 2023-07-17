From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/python: clarify allowance of using toosl to autogenerate packages
Date: Mon, 17 Jul 2023 15:43:00 +0000
Message-ID: <243848.rc1265561216@nixpkgs.nixlore.dev>
In-Reply-To: <243848.patch.0a47d548015e@nixpkgs.nixlore.dev>
References: <243848@nixpkgs.nixlore.dev> <243848.patch.0a47d548015e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243848#discussion_r1265561216
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1514,11 +1514,10 @@ Note: There is a boolean value `lib.inNixShell` set to `true` if nix-shell is in
> [...]
> -community to help save time. No tool is preferred at the moment.
> -
> -- [nixpkgs-pytools](https://github.com/nix-community/nixpkgs-pytools)
> -- [poetry2nix](https://github.com/nix-community/poetry2nix)
> +Packages inside nixpkgs must use the `buildPythonPackage` or `buildPythonApplication` function,
> +because we can only provide security support for non-vendored dependencies.
> +However other tools exist in the community to help save time.
> +A list of available tools can be found in [awesome-nix](https://github.com/nix-community/awesome-nix#python).

That makes me uneasy, because it recommends poetry2nix (which we don't want) and machnix (unsupported). Not sure about pip2nix.

At this point, the only tool I can recommend is [nix-init](https://github.com/nix-community/nix-init).

```suggestion

We recommend [nix-init](https://github.com/nix-community/nix-init) for creating new packages, as it already prefetches the source, parses dependencies for common formats and prefills most things in `meta`.
```
