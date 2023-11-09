From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 09 Nov 2023 09:40:39 +0000
Message-ID: <256230.c1803483429@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1803483429
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just use [makeImpureTest](https://github.com/NixOS/nixpkgs/blob/73efbd90a7cb3375ab08a3aee77002e18aecf1e3/pkgs/build-support/make-impure-test.nix)?

Thanks @Madouura, I wasn't aware of this prior work!

From what I see the scope is different, but also some implementation choices also differ and happen to be relevant to our use-case:

1. `makeImpureTest` lets a derivation list the additional paths statically, just like `__impureHostDeps` does.
  
   In case of e.g. CUDA tests we also need to expose the `libcuda.so` driver, which we only know the location of for NixOS hosts (and even that might change in later releases), so the user has to provide the actual location of the driver, and it would have to be mapped to `/run/opengl-driver/lib` in the sandbox. Currently, this should still be an issue with mesa as well
2. `makeImpureTest` transforms a derivation into a script, that outputs the correct nix-build invocation for the user manually to pick up and execute (`$(...)`). That's two sequential nix-builds per test and there's a kind of a [red-blue](https://journal.stuffwithstuff.com/2015/02/01/what-color-is-your-function/) situation about normal versus "impure test" derivations: you can't just assemble several "impure tests" into one derivation or an attrset of derivations that nix-build or other tools would just automatically pick up and build. I think, though, we could in principle rewrite `makeImpureTest` using the `__impureHostDeps` trick mentioned in the issue description!

The intent of this PR is to make GPU-dependent derivations more "normal": they may request the `"cuda"` feature, which is no different from e.g. `"kvm"`, and that's all they request. Nix may or may not find builders configured to support that feature. A host running Nix within a FHS-distribution may be configured to support that feature as well, by mapping `libcuda.so` from a different location. A pure un-marked derivation may depend on the outputs of a GPU-dependent derivation. This, in particular, makes it easier to integrate GPU tests into existing Nix-based CIs like Hercules...

So, while you could update `makeImpureTest` to issue a different command that would e.g. account for "drivers from FHS-distributions", and while you could pass various extra `requiredSystemFeatures` markers to `makeImpureTest` as an argument, and while you cold probably eliminate the red-blue distinction, I feel like our CI needs are better described as "host configuration". That's then the new scope.
