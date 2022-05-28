From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper produces binaries for build instead of host
Date: Sat, 28 May 2022 10:41:26 +0000
Message-ID: <175045.c1140234184@nixpkgs.nixlore.dev>
In-Reply-To: <175045@nixpkgs.nixlore.dev>
References: <175045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175045#issuecomment-1140234184
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv` is special: All packages in a package set are host→target (e.g. the normal `gcc` attribute), `stdenv` however is derived from `buildPackages` and re-exposed as the thing that builds *this* package set. This gives rise to the inconsistency that `stdenv.cc` is one of the few attributes in the package set that's build→host.

Putting `makeBinaryWrapper` into `nativeBuildInputs` (where it conceptually belongs) will of course pick `buildPackages.stdenv`, since it itself comes from `buildPackages`.

To pick the default compiler we should use to build here, it should take `targetPackages.stdenv.cc` by default where `targetPackages` would then be the package set *produced by* `buildPackages` which is the actual cross compiled set: `pkgsCross.aarch64-multiplatform.buildPackages.targetPackages.stdenv == pkgsCross.aarch64-multiplatform.stdenv`.

We need to jump through these hoops because, unfortunately the default compiler / libc etc. picking logic is only done as part of picking the `stdenv`'s from the *previous* package set.
