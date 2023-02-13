From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Mon, 13 Feb 2023 11:03:13 +0000
Message-ID: <209099.rc1104310984@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1099026923@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1099026923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1104310984
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -190,6 +193,80 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      # Tracks the list index in the fold accumulator
> +      (foldl' (i: path:
> +        if isValid path
> +        then i + 1
> +        else throw ''
> +          lib.path.subpath.join: Element at index ${toString i} is not a valid subpath string:
> +              ${subpathInvalidReason path}''
> +      ) 0 subpaths);

I really don't like the abuse of the exception "side effect" here.
It starts with `assert`, which is never triggered and then it continues with `assertMsg`, which is also never triggered. The final error happens to be in the error message of `assertMsg`, evaluated when it almost triggers.
This is enough reason to just use an `if` expression instead.

Final nitpick: assertions are for checking the invariants of self-contained software units, and not for input validation across a public interface. See [assert (verb)](https://en.wiktionary.org/wiki/assert)
> 1\. To [declare](https://en.wiktionary.org/wiki/declare) with [assurance](https://en.wiktionary.org/wiki/assurance) or plainly and strongly; to state positively.
> [...]
> (programming) To specify that a condition or expression is true at a certain point in the code.
