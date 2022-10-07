From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.lazyFunction: init
Date: Fri, 07 Oct 2022 21:36:41 +0000
Message-ID: <194514.rc990513167@nixpkgs.nixlore.dev>
In-Reply-To: <194514.rc990477041@nixpkgs.nixlore.dev>
References: <194514@nixpkgs.nixlore.dev> <194514.rc990477041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194514#discussion_r990513167
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -467,6 +471,41 @@ rec {
> [...]
> +    `args: { r = foo args.a args.b; }`.
> +
> +    It is not compatible with ellipsis patterns, `{ ... }:`, because only the
> +    explicitly declared parameters are passed through. For example, the
> +    following will not work: `lazyFunction(args@{ a, ... }: args.b)`;
> +    even if the caller provides `b`.
> +
> +    It also removes the checks against unexpected arguments.

Somewhat jokingly I wrote https://github.com/NixOS/nixpkgs/pull/194992, which could check for some of these limitations in the code itself
