From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Tue, 31 Jan 2023 17:25:24 +0000
Message-ID: <211783.c1410780691@nixpkgs.nixlore.dev>
In-Reply-To: <211783@nixpkgs.nixlore.dev>
References: <211783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783#issuecomment-1410780691
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should really be fixed in Nix. With a proper deprecation strategy this should not be a problem. E.g. introduce a `derivationSemantics` attribute for `derivation`, defaulting to `0`, but if it's explicitly set to `1` it will have the new behavior. Then to deprecate `0` and make `1` the default:
- First give a warning when (`derivationSemantics` is unspecified or set to `0`) and setting it to `1` would change semantics
- In a future Nix version (once a NixOS release has passed), change this to an error, forcing everybody making use of the old semantics to set it to `1` or to not rely on them (with a `builtins.unsafeDiscardStringContext`)
- Finally after more Nix and NixOS releases, change the default of `derivationSemantics` to `1`, so that the new semantics are the default

If you want this to be more expressive you can also do something like `__semantics.depCheckDeps = "include" | "exclude"`

We should be brave enough to deprecate problematic behavior, otherwise these problems will never be fixed.
