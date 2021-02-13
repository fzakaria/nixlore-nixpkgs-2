From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.tests: test overriding functions
Date: Sat, 13 Feb 2021 08:49:00 +0000
Message-ID: <112978.rc575641328@nixpkgs.nixlore.dev>
In-Reply-To: <112978.patch.356d85b7de47@nixpkgs.nixlore.dev>
References: <112978@nixpkgs.nixlore.dev> <112978.patch.356d85b7de47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112978#discussion_r575641328
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -101,6 +101,24 @@ let
> [...]
> +        self = python.override {
> +          packageOverrides = extension;
> +          inherit self;
> +        };
> +      in self;
> +    in assert myPython.pkgs.foobar == myPython.pkgs.numpy; myPython.withPackages(ps: with ps; [ foobar ]);
> +    # overrideScope is broken currently
> +    # test-overrideScope = let

@Ericson2314 @Infinisil overrideScope seems to function partially here; the package set is correctly overridden, however, the interpreter that is part of the set is not informed of the update, and hence `withPackages` or `buildEnv` is given the old set. What's needed I think here is what is done with `packageOverrides`; to pass `self` (the new interpreter) as well.

Ideally we would not need to pass the interpreter when overriding, but I don't see any way around that when `withPackages`/`buildEnv` is part of the interpreter, and not of the package set.

Any views on that? This relates to the `pythonPackages` versus `python.pkgs` and where should `withPackages` be discussion on the RFC.
