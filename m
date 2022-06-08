From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-cross.nix: fix cross bootstrap tools eval
Date: Wed, 08 Jun 2022 16:13:17 +0000
Message-ID: <176901.c1150120716@nixpkgs.nixlore.dev>
In-Reply-To: <176901@nixpkgs.nixlore.dev>
References: <176901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176901#issuecomment-1150120716
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is very gross it is _part_ of the package set and not some out of band convenience.

I strongly disagree.  You _need_ cross compiled derivations to be accessible inside the package set, because sometimes (not often, but sometimes) you have a package that depends on specifically the static version of another package, or a cross-compiled version.

Additionally, in all-packages.nix there are a bunch of packages using `pkgsCross`.  `nixpkgsFun` being inaccessible except to privileged attributes inside stage.nix means that doing anything for multiple systems involves needless Nixpkgs re-evaluations, and `pkgsCross` and friends are the only mitigations.
