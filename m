From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 16 Dec 2020 11:21:30 +0000
Message-ID: <100655.c746134070@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-746134070
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The price NixOS pays for not being compatible with other distros is ... it's not compatible with (binaries like Steam that are compiled for) other distros. I have some sympathy for NixOS' goals and design principles, but you can't really say you didn't bring this on yourselves!

I do want to get pressure-vessel working everywhere, but I'm afraid NixOS is quite far down the priority list, because the differences between the distros that *do* work (Ubuntu, Fedora, Arch, etc.) are much smaller than the differences between all those and NixOS.

https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/merge_requests/182 will maybe help, but that branch doesn't work yet. After landing a fixed version of that, we would still need to know a path where we could put a `ld.so.cache` so that NixOS' glibc would read it. If NixOS' glibc could be made to read a particular constant, hard-coded filename - preferably `/etc/ld.so.cache`, so that it's identical to the Debian, Red Hat and Arch families of distros - then that would help a lot. Even if it doesn't normally exist on NixOS systems, having glibc *try it first and see if it exists* would be enough, I think. Or, if that's unacceptable to NixOS' glibc maintainers: if there was a parallel build of glibc that *does* read `/etc/ld.so.cache`, and the FHS container that @moben mentioned could be made to use that glibc instead of the normal one, then that could also be a route towards success.

Alternatively, when I teach pressure-vessel to be able to work from within a Flatpak environment (which is a higher priority for me, because I suspect Steam-on-Flatpak has more users than Steam-on-NixOS and it's a more "normal" FHS environment), using the unofficial Steam package from Flathub could be a route to use Steam on NixOS with fewer NixOS-specific oddities.

> So, I found out Nix ships it's own Scout runtime

Sorry, Valve can't really support this. If it happens to work, good luck! but the only environment that's really feasible to support is putting Valve's official scout `LD_LIBRARY_PATH` runtime (the one with `run.sh`) on top of some sort of FHS environment (either a FHS-compatible real host OS, or a more-FHS-compatible container on NixOS like the one @moben has referred to).

> Will there be a similar way to use a modified Soldier runtime, or will Steam only use Soldier as shipped through Steam?

I can't guarantee anything either way. I'm hoping there will eventually be a way to run Proton on unofficial runtimes that claim to be soldier-compatible, similar to the way it's possible to tell Steam to use unofficial builds of Proton, because that would make my life easier when testing new versions of soldier - but at the moment that isn't possible, and the only way I can test new versions is to overwrite parts of the "real" soldier runtime.

If this becomes possible, then Valve will not be able to provide any support for it, but if it works, great.

Do bear in mind, though, that the entire point of these containers is to present a predictable interface to the games, so that each game doesn't need to be able to run on all of Ubuntu, Fedora, Arch, NixOS, and so on. The more an unofficial container runtime diverges from soldier, the less likely it is that games will still work.
