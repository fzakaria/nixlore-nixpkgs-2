From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaml-cpp: 0.7.0 -> 0.8.0
Date: Thu, 02 Nov 2023 15:00:34 +0000
Message-ID: <249947.c1790902721@nixpkgs.nixlore.dev>
In-Reply-To: <249947@nixpkgs.nixlore.dev>
References: <249947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249947#issuecomment-1790902721
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the review delay, should have more free time for this now. Re-running the review to test everything.

Regarding the changes:
- The ones to `yaml-cpp` look fine to me, as a maintainer of that package.
- The patches to `krita` and `olive-editor` & fix to `openimageio` seem minor enough to be okay in principle.
  - In the case of the `olive-editor` one, I think it's common practice to at least add a comment linking to the open PR to help with tracking the issue/fix. If you open the commit URL, it's not possible to immediately tell what repo/branch/PR this belongs to.
  - For the `openimageio` one, a link to the upstream CMake issue would be nice, like you did for the `opencolorio` one.
- I'd prefer if one of the pinged maintainers had a look over the changes to `opencolorio`. IMO, on x86_64, it would likely be better to disable all `OCIO_USE_*` SIMD options not available in the base x86_64-v1 we're still aiming for until https://github.com/NixOS/nixpkgs/pull/202526 or another PR bumps it to something newer. According to https://en.wikipedia.org/wiki/X86-64#Microarchitecture_levels, of the available SIMD options, v1 should only guarantee SSE2.
