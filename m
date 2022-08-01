From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Mon, 01 Aug 2022 18:23:29 +0000
Message-ID: <170215.c1201553939@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1201553939
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I just finished a build based on f98c76ac66611b10fa4c2bb58cf3f98dbdf453dd (before the big review).

With rebuilt bootstrap files my system works fine except for the library "fmt" (pkgs/development/libraries/fmt, not the OCaml module) which is pulled in by nheko and its ecosystem of dependencies. It fails with a linker error (something something typeinfo for __ieee128) in a test suite, which can be disabled by setting the `-DFMT_TEST=OFF` flag (not, as one might think, setting `doCheck = false;` since the expression explicitly has `doCheck = true;`). With that disabled, everything I use (except firefox, which I've had to take out of my build on the Talos a few months ago) builds and, AFAICT, works fine. (unsurprisingly; I doubt anything except hardcore numerics stuff seriously uses float128)

> > @amjoseph-nixpkgs Do you have the expression for the SPI image posted somewhere?
> 
> Give me a few days to clean it up; yes, I will definitely be posting it -- everything up to userspace `PID=1` (you can use `init=/bin/sh` instead). It turned out really slick, a great example of what can be done with nix and nixpkgs.

Cool, looking forward to it.

> > As for browsers, firefox used to build fine with LTO disabled
> 
> But no Javascript JIT, right? The ModernWeb is kinda painful with interpreted javascript, unfortunately frowning_face.

Yeah, no JIT (but wasn't the Talospace guy working on that?). Still, it was significantly faster at loading things like the Twitch video list than my Pinebook Pro, which I would assume has JIT (though I've been told V8 is much better on aarch64 than SpiderMonkey; still, even a low-hanging-fruit JIT implementation should be multiple times as fast as bare interpreter, no?).

> > qtwebengine builds with a certain patch set (which I think I grabbed from Gentoo, I don't remember very well), so maybe chromium will too?
> 
> Yes, I had my eye on that, as well as Raptor Computing's patches to chromium and ungoogled-chromium. But I'm not sure if packaging those would be acceptable to nixpkgs. If it is I would certainly write a nice clean expression for those. But the patches are maintained out-of-tree, due to what appears to be some kind of corporate-political situation (links: [`chromium`](https://groups.google.com/a/chromium.org/g/chromium-dev/c/z5qbhoV-fNU/m/jPt1PY_MAgAJ), [`ring`](https://github.com/briansmith/ring/pull/1057)). Both the Chromium and Ring patches have been ignored for over two years now without upstream review. But I guess technically the same is true of the ungoogled-chromium patchset.

Come to think of it, I think `ring` might have been the newly failing dependency of firefox … if this has been a long-standing issue, was it simply not a dependency until a few releases ago?

I was aware of the issues with upstreaming ppc64le support to chromium. I think it's ironic coming from the company that was building POWER9 OCP servers, but as we say in German "the left hand doesn't know what the right hand is doing" in big organizations.

Personally, I have the patches to qtwebengine in a local overlay, not messy enough to need patches in nixpkgs directly.
