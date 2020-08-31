From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Mon, 31 Aug 2020 15:50:40 +0000
Message-ID: <95536.c683864835@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-683864835
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra

>   * It's yet another undiscoverable "magic" mechanism like `.override` and `.overrideDerivation`.

I think it's justified for this case, because the alternative of it being something like `pkgs.makeInputDerivation <drv>` would require changes to every projects `shell.nix` file in order for them to use this feature. And such an `inputDerivation` concept is very much tied to the derivation itself, every derivation has it.

>   * It's yet another derivation attribute that prevents all derivation inputs from being garbage-collected. It doesn't make the GC situation worse in itself but it's another GC-preventing feature that we can never get rid of.

I see this `inputDerivation` feature as only a temporary solution, because ideally it would be implemented in Nix itself (it has all the info to do that). Maybe via something like `nix-shell <file> --list-immediate-dependencies` as suggested by @fzakaria. If that's done, we can get rid of this in nixpkgs with an `inputDerivation = throw "Use nix-shell --list-immediate-dependencies instead"`. For now though, this is the next best way to do this without requiring a Nix change.

> The name `inputDerivation` is also not very descriptive. It's not very clear what an "input derivation" is and how it relates to shells.

I'm open to a better name. I chose `inputDerivation` because it's the "Derivation that depends on all build inputs of another derivation". Maybe one of:
- `buildableShell` (because it's essentially a `nix-shell` environment you can build)
- `inputClosure`/`buildInputClosure` because it's the closure of all input derivations, though their closure isn't really an important part
- `derivationInputPropagator`/`buildInputPropagator` because it propagates build inputs to runtime dependencies

Any other/better ideas?
