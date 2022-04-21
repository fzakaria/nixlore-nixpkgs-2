From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] graalvmXX-ee: remove; graalvmXX-ce: remove Ruby/Python/WASM support
Date: Thu, 21 Apr 2022 17:35:41 +0000
Message-ID: <168816.c1105502955@nixpkgs.nixlore.dev>
In-Reply-To: <168816@nixpkgs.nixlore.dev>
References: <168816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168816#issuecomment-1105502955
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actively use TruffleRuby and have been in the process of investigating a fix for it. This will make the investigation just slightly harder to do, I guess — the customized call to get it back is like [shown here](https://github.com/NixOS/nixpkgs/pull/168908)?

I am not against supporting other languages in our GraalVM setup, however if we do want to do this I would much prefer a composable approach. Like, we could have separate derivations, one for each programming language, and them we could have something like:

```nix
{ graalvm-ce-custom = graalvm17-ce.overrides { extraSVMs = with graalvmCEPackages; [ PythonSVM RubySVM ]; }
```

This way, we can keep maintenance of each separate language in their own individual derivations, instead of having a huge one where everything needs to be working instead.

> Regarding the fix, here's one issue my friend and I opened upstream so far: [oracle/graal#4478](https://github.com/oracle/graal/issues/4478)
> 
> It's a pretty interesting issue - the Nix builder was running `patchelf` over a bunch of shared libraries that actually contain LLVM bitcode for Sulong (they are Ruby C extensions compiled for TruffleRuby), and the changes `patchelf` made exposed a bug in Sulong's implementation of ELF loading. Hopefully they fix this upstream, but I also experimentally verified that I can build a much-less-broken TruffleRuby locally by making `patchelf` skip those files. There are a few kinks to iron out, and I've been busy, but I may be able to make a nixpkgs PR for this soon.

Nice to know that someone is looking for those issues :+1:. While I don't want to ever re-introduce all programming languages in the same package as we used to have in the past, the approach that I proposed above would easily get a +1 for me.

But of course, if you're not up to this you can also just commit the fixes inside the current derivation and leave it behind a the `withRubySvm` flag. This has the issue of not being tested once we update the GraalVM again, but it will work at least for your case.

> I had a related general question: is the nixpkgs derivation still only fetching release jars from upstream? I am curious what it would take to make building from source work, because that might give us some more flexibility around avoiding patchelf. I can see how it might be a big effort, though.

We used to build GraalVM from sources in the past, but it was a huge monumental effort to do each update that eventually it started to get stale, until I removed some time ago: https://github.com/NixOS/nixpkgs/pull/141812.

As you can see by it, it needed a huge amount of patches and it was by far one of the most complex derivations I have ever seen in `nixpkgs`. However, if you want to try it again this can serve as a base.

BTW, you will need a very beefy machine to build this, because AFAIR this failed to build on Hydra because of lack of memory (I think if we set `requiredSystemFeatures = [ "big-parallel" ];` it may have worked, but we never did this). I got it to build successfully with 32GB of RAM, but YMMV.
