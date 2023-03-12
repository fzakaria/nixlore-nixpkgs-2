From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: clean up the eval-config interface
Date: Sun, 12 Mar 2023 19:30:05 +0000
Message-ID: <220743.c1465280285@nixpkgs.nixlore.dev>
In-Reply-To: <220743@nixpkgs.nixlore.dev>
References: <220743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220743#issuecomment-1465280285
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem even persists in `lib.nixosSystem`, which should not have `system` parameter. Coincidentally that's also why the `system = null` behavior is special in `eval-config`, so that `nixosSystem`, which is experimental, can bypass a bad legacy behavior, without breaking old configurations.

I think this PR is a bit hard to reason about, because it touches so many lines, but rather than redoing this PR carefully to minimize the diff, I think we should soft-deprecate (not even a warning) and provide a better alternative.

A good location for this is the NixOS library `nixos/lib/default.nix`, which also contains the highly experimental entrypoint for NixOS with a minimal module list, `evalModules`, and it provides the official API for the VM test framework. It is available as `nixpkgs.lib.nixos.*`. Unlike `nixpkgs.lib.nixosSystem`, the NixOS library is accessible to non-flake users.

Perhaps we could
1. Factor the remaining non-minimal, non-legacy logic into a new entrypoint such as `nixpkgs.lib.nixos.eval`. Document it in the manual.
2. Make `eval-config.nix` use it.
3. Replace all `eval-config.nix` "documentation" by comments that `eval-config.nix` is not a public api, referring readers to the documentation for the official entrypoint. (I would have typed "new entrypoint", but fun fact: `eval-config.nix` is not documented in the manual. It's all just lore and people reading the code. `nixos-rebuild` is pretty much the only public entrypoint.)
4. Make `nixosSystem` also call the official non-flake entrypoint. Perhaps even deprecate it, because why `nixosSystem` instead of `nixos.eval`?

All this is probably best done as a series of PRs, where only 1 and 2 are combined into one PR.

I guess we could rephrase the problem statement: NixOS has neither a good, nor public-and-documented entrypoint for Nix expressions to evaluate a NixOS configuration.
