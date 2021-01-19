From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 19 Jan 2021 14:40:20 +0000
Message-ID: <100655.c762883300@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762883300
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aren't there other distributions besides NixOS that do this differently?

Of course there are, because why would things ever be simple? :-(

But it's consistently one way round: most distros have other names under which their dynamic linker can *also* be found (via symlinks), and a few distros hard-code their local dynamic linker name into some or all of their binaries instead of the conventional one (which makes that distro's binaries unsuitable for copying to a different, newer distribution and running there); but any distro that is interested in making it possible to run third-party binaries (typically compiled on an ancient version of Red Hat or Ubuntu for maximum portability) needs to be providing the name from glibc's ABIList in addition to their own preferred name.

For most distros (in particular the Red Hat and Debian families, and the freedesktop.org SDK used in Flatpak), the canonical name that gets hard-coded into their binaries *is* the name from the ABIList. This is the assumption that pressure-vessel started off with, and it makes things simple.

The counterexamples that I (now) know of, apart from NixOS, are:

* Arch Linux uses the conventional name from the ABIList in *most* binaries, but executables built as part of their glibc hard-code a different name. pressure-vessel [works around this with a symbolic link](https://gitlab.steamos.cloud/steamrt/flatdeb-steam/-/commit/2e0983ac0a1cbc7c58f59fa401b2f4b7d2405549) so that executables originating from Arch Linux can find their required ld.so in the container.
* Exherbo uses their own unconventional name in the style of the traditional cross-compilation layout (`/usr/x86_64-pc-linux-gnu/lib/something`), consistently throughout the distro for each architecture. pressure-vessel [doesn't work on Exherbo yet](https://github.com/ValveSoftware/steam-runtime/issues/230) due to various other things being unconventional on Exherbo, but we're trying to resolve this with symbolic links, similar to Arch.

One of the things that makes NixOS harder to deal with than those is that if I understand correctly, NixOS' dynamic linker path doesn't just differ from the de facto standard in glibc upstream's ABIList, it also differs between builds of NixOS: builds of NixOS with different versions of glibc are not intended to be ABI-compatible with each other, because they don't need to be, due to Nix's design where a change in a package at the bottom of the dependency stack always results in a ripple of rebuilds going up the dependency stack towards each leaf, and leaf packages that have not yet been rebuilt continue to use the old glibc until they are. This is fine if you are running a 100% open source stack that you have total control over and you don't mind rebuilding the world every time (it isn't the engineering tradeoff I'd make, but my priorities are not the same as yours), but runs into problems if you're dealing with proprietary binaries like Steam and typical commercial games, which you have no opportunity to rebuild.
