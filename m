From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider building GHC with Haskell libraries linked in statically
Date: Mon, 05 Jul 2021 17:05:32 +0000
Message-ID: <129245.c874241200@nixpkgs.nixlore.dev>
In-Reply-To: <129245@nixpkgs.nixlore.dev>
References: <129245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129245#issuecomment-874241200
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked on `#ghc` chat and got suggestions that this is probably not a good idea:

@mpickering says:

> There are a lot of issues with the linker built into GHC, so TH will not work with nixpkgs provided GHC for some cases.
> If you need to dynamically load certain libraries, just look at the [HLS issue tracker](https://github.com/haskell/haskell-language-server/issues).

@adamse concurs:

> I agree with mpickering that it will cause pain for TH and sometimes ghci.

---

My original question was:

> I'm planning to switch the nixpkgs GHC buidls from defaulting to` DYNAMIC_GHC_PROGRAMS=YES` to `NO`, to get 4x faster-starting GHCs. Will this prevent the creation of `.so` files entirely, thus making dynamic linking impossible, or will `-dynamic-too` still be active?

the latter part of which @adamse explained:

> You can still build .so's (with or w/o -dynamic-too), but [concerns quoted above]

---

@mpickering explained that `haskell-language-server` distributes GHCs with Haskell libraries statically-linked in, and that this creates many problems for them. It is currently unclear to me _why_ `haskell-language-server` does that then, as it seems that they could just as well provide a `DYNAMIC_GHC_PROGRAMS=YES` for download for e.g. VSCode users. I asked that upstream: https://github.com/haskell/haskell-language-server/issues/2000

---

I don't really understand why linking e.g. `libHSfilepath-*` statically into the ghc binary affects TemplateHaskell at all. If anybody could find a resource that we could link to from the GHC nix derivations, we could close this ticket as something we don't want to do.
