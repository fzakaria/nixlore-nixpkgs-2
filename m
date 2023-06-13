From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: fix crossSystem localSystem comparison
Date: Tue, 13 Jun 2023 08:10:39 +0000
Message-ID: <237427.c1588774720@nixpkgs.nixlore.dev>
In-Reply-To: <237427@nixpkgs.nixlore.dev>
References: <237427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237427#issuecomment-1588774720
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we could fix 100% of the problem by fixing function comparison in Nix?

It's fundamentally unfixable because of undecidability. We _should_ make it throw, but that's a big breaking change.
I suppose we could make equality overridable. That would still take a while to be available in Nixpkgs, fwiw.

> ```
> error: Neither nixpkgs.hostPlatform nor the legacy option nixpkgs.system has been set.
> ```

That shouldn't happen. You've specified `pkgs` manually, so the options in `misc/nixpkgs.nix` should be ignored. However, it is set through `_module.args.pkgs` and not through `nixpkgs.pkgs` so `misc/nixpkgs.nix` doesn't know that it should disable its assertions.

I've added a safe alternative read-only nixpkgs module as part of this.
 - https://github.com/NixOS/nixpkgs/pull/230523

Maybe that should be loaded by `nixosSystem`/`eval-config.nix` when `pkgs` is set, or maybe its behavior should be integrated into the standard module. That's a quite a challenge, not to break existing configs while making subtle changes there, but if we're willing to break the `pkgs` argument behavior anyway...

For now you could fix your example by setting the `nixpkgs.pkgs` option instead of the `nixosSystem` `pkgs` argument.
