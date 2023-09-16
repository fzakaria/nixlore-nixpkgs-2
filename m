From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce a bazel-wrapper
Date: Sat, 16 Sep 2023 19:02:14 +0000
Message-ID: <226049.c1722294878@nixpkgs.nixlore.dev>
In-Reply-To: <226049@nixpkgs.nixlore.dev>
References: <226049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226049#issuecomment-1722294878
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this issue only about using the nix-packaged Bazel outside nix-build, or is this also about fixing the effectively unusable (at least when it comes to tf, tfp, xla in nixpkgs) buildBazelPackage?

When I originally built the wrapper it was just about having a reproducible environment around Bazel. But now I'm quite interested in getting a better build experience for xla and jax to stick as close to upstream as possible. So I guess I'm saying that the current `buildBazelPackage` is indeed fairly useless and the current configurations are IMO too complicated and error-prone to reasonably work with it.

I'm still trying to understand the internals in nix a bit better, but so far I still think that something like a `bazelStdEnv` could potentially simplify the builds for XLA and JAX a lot.

> Btw, @aaronmondal you mention bzlmd. Do you know if the lockfile it generates includes the transitive dependencies/can it be used same as Cargo.lock or poetry.lock? In the context of tf/tfp/xla, could we write a bzlmodHook, similar to cargoSetupHook, and just re-use the bazel-generated lock file to fetchurl all the dependencies tf might want during the nix-build?

AFAIK the lockfile contains the hashes of the sources for the bazel registry dependencies, i.e. the starlark sources of custom build rules. Note that this is still experimental and last time I checked (~3 months ago) it didn't work with nix-built bazel at all.

I might be wrong though. I can very well imagine that the lockfile has a similar functionality as what you describe. Even if it doesn't it can be changed in bazel. The larger hurdle I see is that neither xla nor jax nor tf nor anyone else has yet migrated to bzlmod lol :rofl: Bzlmod makes it a lot harder to use hacky workarounds, and there are ... a few of those in xla and friends :laughing:

> My understanding now is that this issue is about being able to re-use a particular configuration of Bazel (which mostly means the choice of toolchains?) between the nix-build and the dev env. Is that understanding correct?

Yes I was originally talking about devenv-interoperability. But I'm starting to think that both a devenv-reusable bazelwrapper and a bazelStdenv in nixpkgs might actually be the same thing.
