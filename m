From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: 3.36.4 -> 3.36.5
Date: Wed, 19 Aug 2020 14:16:22 +0000
Message-ID: <95474.c676430532@nixpkgs.nixlore.dev>
In-Reply-To: <95474@nixpkgs.nixlore.dev>
References: <95474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95474#issuecomment-676430532
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test seems to be blocking unstable channel now, even though it passed here.

https://hydra.nixos.org/build/125573530

I can also reproduce the failure locally using `nix-build -A nixosTests.gnome3`. And when I revert 496818f, it seems to work again. Consistently.

I tried bisecting mutter itself but it does not seem to make much sense:

```
# bad: [7d061a06dec02278bef1054e502cae8837c39f2f] Bump version to 3.36.5
# good: [d03deb006c4154232ee257a8a16fee4ea61f3286] Bump version to 3.36.4
git bisect start '3.36.5' '3.36.4'
# bad: [ef3dac70648196de8e291708eaa1cf68dc2eec28] Update Brazilian Portuguese translation
git bisect bad ef3dac70648196de8e291708eaa1cf68dc2eec28
# bad: [2d899596e21d43ab241d0ba37c0a9f90c2e610be] screen-cast/src: Make record functions return an error when failing
git bisect bad 2d899596e21d43ab241d0ba37c0a9f90c2e610be
# bad: [b1d45820efc5c9136f12d8a3b97a573a2eede9e7] screen-cast/window-stream-src: Fix indentation
git bisect bad b1d45820efc5c9136f12d8a3b97a573a2eede9e7
# bad: [d07335cd4ca094d790eac75e75cff01a28fda827] screen-cast-src: Make the two record vfuncs more similarly named
git bisect bad d07335cd4ca094d790eac75e75cff01a28fda827
# first bad commit: [d07335cd4ca094d790eac75e75cff01a28fda827] screen-cast-src: Make the two record vfuncs more similarly named
```
