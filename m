From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Sat, 30 Jul 2022 13:55:20 +0000
Message-ID: <178442.c1200162124@nixpkgs.nixlore.dev>
In-Reply-To: <178442@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#issuecomment-1200162124
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/freebasic/fbc/issues/387 for the build date and hardcoded some values in the mean time.

All tests now work thanks to some upstream fixes (https://github.com/freebasic/fbc/issues/382) and custom changes (https://github.com/freebasic/fbc/issues/385), at least on x86_64-linux.

I've also spent some time with splitting up the build process so `pkgsCross.<target>.fbc` should mostly work for supported platforms (gnu32, ppc64, mingwW64):

- do a minimal bootstrap of the pre-translated sources, for the build platform
- use the bootstrapped version to translate & build another minimal version of the patched one, with the compiler built for the build and the rtlib for the host platform
- do a full rebuild of the sources with a patched version, completely for the host platform now
(some unpatched changes from the bootstrap compiler remain in the first patched build and patching the pre-translated sources seemed trickier to me than this song & dance)

We can also run some of these on ofborg (and hope that the demo effect doesn't backstab me here):

@ofborg build pkgsCross.ppc64.fbc pkgsCross.mingwW64.fbc

Edit: GitHub UI doesn't show them anymore but they did pass.

`-dynamic-linker` I don't quite know how to tackle. The various linker paths are actually [hardcoded in the compiler based on the target platform](https://github.com/freebasic/fbc/blob/42f4f6dfdaafdd5302a647152f16cda78e4ec904/src/compiler/fbc.bas#L848-L870). Inside of the build environments it shouldn't matter because the path gets patched anyway, just something to keep in mind when used interactively I suppose.
