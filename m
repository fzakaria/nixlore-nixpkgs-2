From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Fri, 10 Mar 2023 17:50:40 +0000
Message-ID: <220310.c1464158888@nixpkgs.nixlore.dev>
In-Reply-To: <220310@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310#issuecomment-1464158888
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > qmake/Makefile (which is generated) has the wrong CC and CXX variables (non prefixed binaries)
> 
> Is that wrong? `qmake` runs on the `buildPlatform` (counterintuitively).
> 
> In theory in order to fit nixpkgs way of thinking, `qmake` ought to be in its own derivation separate from `qtbase`. But that would be a pretty huge undertaking for a library that is no longer actively developed upstream...
> 
> Edit: or we could think of `qmake` as being a compiler, and give it a `targetPlatform` (so `qmake`'s `(build==host)!=target`)

`pkgsCross.aarch64-multiplatform.buildPackages.qt5.qtbase` (nativeBuildInputs) already builds, while this is making it possible to build `pkgsCross.aarch64-multiplatform.qt5.qtbase`(buildInputs) from which binaries won't be run on buildPlatform so using the non-prefixd binaries to build it seems like a bug

adding `buildPackages.stdenv.cc` to `qtModule` is especially wrong

even if a build build compiler was needed then `buildPackages.stdenv.cc` should go in to depsBuildBuild
