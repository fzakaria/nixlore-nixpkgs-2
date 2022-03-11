From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Fri, 11 Mar 2022 10:36:27 +0000
Message-ID: <97023.c1064987602@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-1064987602
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what I'd try is

1. Extend types and `options` so we can retrieve all submodules out-of-band,
2. Write a function for inheriting checks from an option,
3. Rename `evalModules` to `evalModulesLazy` in all of `lib/`,
4. Write `evalModules` using `evalModulesLazy`, but performing the checks before returning `config`. This solves the strictness problem by removing all intermediate "seqs", while module system users still run checks by default.

Making (2) automatic would be nice but also seems like a performance hazard, especially without a minimal module list. It'd be a one-liner inside the `mkIf cfg.enable`. Something like

    config = mkIf cfg.enable {
      checks = inheritChecks options.services.foo;
    };

or maybe it should be like this

    config = mkIf cfg.enable { ..... };
    checks = inheritChecks cfg.enable options.services.foo;
