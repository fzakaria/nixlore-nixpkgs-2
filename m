From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Tue, 21 Mar 2023 02:50:02 +0000
Message-ID: <220310.c1477208452@nixpkgs.nixlore.dev>
In-Reply-To: <220310@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310#issuecomment-1477208452
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgsCross.aarch64-multiplatform.buildPackages.qt5.qtbase` (nativeBuildInputs) already builds, while this is making it possible to build `pkgsCross.aarch64-multiplatform.qt5.qtbase`(buildInputs) from which binaries won't be run on buildPlatform so using the non-prefixd binaries to build it seems like a bug

I'm having trouble understanding this, except for the last bit about prefixes, which I disagree with: the fact that native compilers are unprefixed is a bug in nixpkgs (which is painful to fix) not a feature.

> adding `buildPackages.stdenv.cc` to `qtModule` is especially wrong
> 
> even if a build build compiler was needed then `buildPackages.stdenv.cc` should go in to depsBuildBuild

Since `qtbase` has no meaningful `targetPlatform` that's a bit of a nitpick, but okay: ceb4d990d2b8d3f9ef82333e6ab5b51022558e41
