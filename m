From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-cross.nix: fix cross bootstrap tools eval
Date: Tue, 28 Jun 2022 10:17:24 +0000
Message-ID: <176901.c1168528305@nixpkgs.nixlore.dev>
In-Reply-To: <176901@nixpkgs.nixlore.dev>
References: <176901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176901#issuecomment-1168528305
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this dislike extend to `pkgs.buildPackages`?

`buildPackages` is different and it is necessary anyways to bootstrap a cross package set, so it's not like we could remove it.

> I always thought of `pkgs: pkgs.pkgsCross._` as the [right inverses](https://en.wikipedia.org/wiki/Left_inverse_function#Right_inverses) of `pkgs: pkgs.buildPackages`.

`pkgs: pkgs.targetPackages` is the correct right inverse (`pkgs.buildPackages.targetPackages == pkgs`). `targetPackages` and `buildPackages` actually traverse the package set chain, whereas `pkgsCross` just replaces the host (and target) platform of the current package set with a new one (so e.g. `pkgsCross.${x}.pkgsCross.${x} == pkgsCross.${x}`).

> If people have to write `(pkgsCross "awesome-platform").myPackage` they may resort to torches and pitchforks...

The bigger problem is that this needs to be recomputed everytime it is used. Nix can share eval work for attributes, but doesn't memoize functions.
