From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove explicit flag to include ZGC
Date: Wed, 30 Aug 2023 18:33:56 +0000
Message-ID: <252181.c1699656543@nixpkgs.nixlore.dev>
In-Reply-To: <252181@nixpkgs.nixlore.dev>
References: <252181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252181#issuecomment-1699656543
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`javaPackages.compiler.openjdk15` does not build because the build applies flags which are not yet supported in the (outdated) JDK 15 version.

`javaPackages.compiler.openjdk16` also does not build for me. I followed https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#building-a-stdenv-package-in-nix-shell-sec-building-stdenv-package-in-nix-shell, and the package fails to build because `make` thinks no work should be done.
If I change the `SHELL` in `nix develop` or `nix-shell` when building openjdk16, the build succeeds. On an earlier commit, https://github.com/nixoS/nixpkgs/commit/cddebdb60de376c1bdb7a4e6ee3d98355453fe56, make fails with the same error *if I use a non-c locale*, but works with `LC_ALL=C`. This no longer works on newer nixpkg revisions.

ETA: `openjdk18` seems to fail with the same error.

As 15 and 16 are out of date in nixpkgs and have reached their EOL, maybe it is best to remove them? In any case, I have no idea why 16 fails and I can't quite explain the behaviour.
