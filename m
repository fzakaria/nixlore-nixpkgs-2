From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sanic: 21.3.2 -> 21.3.4; fix tests
Date: Fri, 30 Apr 2021 01:48:04 +0000
Message-ID: <120881.rc623531667@nixpkgs.nixlore.dev>
In-Reply-To: <120881.rc623239660@nixpkgs.nixlore.dev>
References: <120881@nixpkgs.nixlore.dev> <120881.rc623239660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120881#discussion_r623531667
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7185,9 +7185,22 @@ in {
> [...]
> +    sanic-routing = self.sanic-routing.overridePythonAttrs (oldAttrs: {
> +      doCheck = false;
> +    });
> +    sanic-testing = self.sanic-testing.overridePythonAttrs (oldAttrs: {
> +      doCheck = false;
> +      dontUsePythonImportsCheck = true;
> +    });
> +  };

So it turns out that `sanic-routing` doesn't actually depend on `sanic` for anything, despite it being listed in `tests_require`, so that package is no longer an issue.

As for `sanic-testing`, my reading of the situation is:
- `sanic` only depends on `sanic-testing` for tests and some backwards compatibility (see also https://github.com/sanic-org/sanic/pull/2009);
- `sanic-testing` does depend on `sanic` at runtime (the imports check can't even be done when it's not present).

Therefore I've added `sanic` as a propagated build input of `sanic-testing`, with special logic to disable all testing when the former is explicitly set to `null` (which we do when building `sanic`). Said special logic is only to avoid having to call both `override` and `overridePythonAttrs` in sequence in `python-packages.nix`.

All in all, this should give us three fully tested packages at the top level.
