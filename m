From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] validatePkgConfig: fix cross-compilation
Date: Sat, 09 Oct 2021 17:36:15 +0000
Message-ID: <141072.c939333031@nixpkgs.nixlore.dev>
In-Reply-To: <141072@nixpkgs.nixlore.dev>
References: <141072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141072#issuecomment-939333031
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change puts a `buildPackages` package in `propagated-build-inputs`, which seems like it would not work with `strictDeps` enabled.

But I did test with strictDeps, and it does work... :/

Are you sure this is the way propagation works? I thought that if X has Y as a nativeBuildInput, and Y has Z as a propagatedBuildInput, then X effectively has Z as a nativeBuildInput as well. I couldn't find specific examples in the documentation but from trying out several cross-compilation scenarios it seems to work this way.

> From what I've seen before, a setup hook should always be put in `buildInputs`, because it can decide by itself what kind of dependency it adds to the derivation.

This is not my experience - makeWrapper, autoPatchelfHook, and fixDarwinDylibNames seem to be the most common makeSetupHook-created setup-hooks and they always go in nativeBuildInputs.

> This is somewhat unintuitive because you already know that it will only add native dependencies, but setup hooks are generic and should be capable of adding `buildInputs` as well, for example. So setup hooks are more like mix-ins, becoming part of your own derivation, rather than wrappers that merely augment a dependency.

Good point, but IME this isn't the way we currently use setup hooks and would require a lot of refactoring, so at least for this PR I'd like to stick with a small change to address the current usage of this setup hook
