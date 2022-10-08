From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 08 Oct 2022 09:59:14 +0000
Message-ID: <189539.rc990620823@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988727459@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988727459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r990620823
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -275,6 +275,51 @@ mkYarnPackage rec {
> [...]
> +  };
> +}
> +```
> +
> +#### Arguments {#javascript-buildNpmPackage-arguments}
> +
> +* `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with `prefetch-npm-deps`.
> +* `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies. Don't set this unless npm tries to write to the cache directory, as it can slow down the build.

So okay, my reviews are often opinionated, but experience shows that less words are better, and less logic is also better, where "better" means "transferring ideas from one head to another such that they are likely to stick".

"Whether to" does describe an option, which is technically correct, but also introduces moving parts into the mental process reading the documentation. It invokes two ideas - something's true or not true.

That the parameter is a Boolean value is already encoded in the name "make X" - one can read that the value is an an assertion about the doc string. Make X = true/false -> (the docstring statement is true/false) [docstring statement].

I think this is different, as it is only one assertion instead of two possibilities, and therefore a bit more straightforward. And the goal should be, in my opinion, to minimize cognitive load for readers while conveying all the necessary information.

That reads consistently with other parameter types when you give them values. E.g. someFlags = [ a b c ] -> flags passed to tool Y.

But all in all I'm not religious about this. Feel free to be not convinced and ignore this one.
