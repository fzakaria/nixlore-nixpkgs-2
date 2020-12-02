From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Improve musl support
Date: Wed, 02 Dec 2020 15:41:11 +0000
Message-ID: <105383.c737311667@nixpkgs.nixlore.dev>
In-Reply-To: <105383@nixpkgs.nixlore.dev>
References: <105383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105383#issuecomment-737311667
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant the difference between `targetPackages` and `pkgsBuildTarget.targetPackages`.

1. `buildPackages` and `targetPackages` are semi-inverses, in that `x.buildPackages.targetPackages = x`, and `x.targetPackages.buildPackages = x` if `x` has a `targetPackages` (during cross the last stage doesn't)
2. `buildPackages` == `pkgsBuildHost`, `targetPackages` -= `pkgsTargetTarget`
3. stdenv.cc is a package drawn from `buildPackages`, like `buildPackages.gcc` or `buildPackages.clang`
3. `<some-cc>.libc` is a package drawn from `targetPackages`, like `glibc` (or `glibcCross`, because GCC bootstrapping is the worst).
4 `pkgsXxYy.targetPackages` = `pkgsYyZz` for some `Zz` (it depends)

Putting it altogether:

1. `pkgsXxYy.targetPackages.stdenv.cc` = `pkgsXxYy.targetPackages.buildPackages.<some-cc>` = `pkgsXxYy.<some-cc>`.
2. `pkgsXxYy.<some-cc>.libc` = `pkgsXxYy.targetPackges.<some-libc>` = `pkgsYyZz.<some-libc>`

`pkgsBuildYy.<some-cc>` means a tool we can run in this derivation, targetting `Yy`. This is what we want!
`pkgsYyZz.<some-libc>` means a library that runs on `Yy`, which is what we want! `Zz` is not determined but that's OK because the target platform of libc is ignored/meaningless.
