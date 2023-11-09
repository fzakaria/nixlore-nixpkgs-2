From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 09:16:16 +0000
Message-ID: <225513.c1803446899@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1803446899
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I must say though I don't think IFD has been allowed in nixpkgs before, so although this has already taken you a while, it might still take longer... Then there's also the matter of how much extra load is this on Hydra?

The saving grace for this PR (I hope) is that no IFD will be performed by Hydra, since we're not actually exposing any Julia environment derivations at the top level. The only IFD will be performed on user machines. FWIW, there is also some precedent for IFD in Nixpkgs for similar situations: for example, `callCabal2nix` for building Haskell environments.

> One more thing about code-generation for now: do you think your artifactsNix could instead generate JSONs

I don't think I understand this one. `artifactsNix` already generates a Nix file which you could open in your editor if you want. There's also the `dependencies` attr, which produces a separate Nix file containing the Julia dependency sources. These Nix files are of limited use on their own because they then get further processed to make the `Overrides.toml` file and Julia depot. What workflow are you trying to enable?

> Also didn't notice if the generated packages' `meta` is being populated (urls, licenses, platforms).

Good point, I think we can probably fill in some `meta` for both Julia sources and artifact derivations.

> Is there a way to infer from Julia's metadata whether the package contains any prebuilt binaries?

Generally speaking `*_jll` packages do, and other packages do not. But I think more or less all prebuilt binaries from the `*_jll` packages will go through the Artifacts system, so we could just put `meta.sourceProvenance = binaryNativeCode` in all the derivations in the `artifactsNix`.
