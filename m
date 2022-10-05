From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs#poetry is broken at nixpkgs-unstable
Date: Wed, 05 Oct 2022 10:39:03 +0000
Message-ID: <193657.c1268258035@nixpkgs.nixlore.dev>
In-Reply-To: <193657@nixpkgs.nixlore.dev>
References: <193657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193657#issuecomment-1268258035
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it is related to `poetry2nix` not a specific upstream issue, it is `git bisect`able1 to a certain commit to `nixpkgs` that does not touch `poetry` at all (13bb0f49f7afe8296452d70e7782ac1d67b064da):
```
13bb0f49f7afe8296452d70e7782ac1d67b064da is the first bad commit
commit 13bb0f49f7afe8296452d70e7782ac1d67b064da
Author: Frederik Rietdijk <fridh@fridh.nl>
Date:   Tue Aug 9 18:48:56 2022 +0200

    buildPython*: wrap setuptools in hook for catching conflicts

    By default buildPython* runs a hook for detecting conflicting packages.
    This hook needs pkg_resources which is part of setuptools.

    Before this commit, setuptools was simply added to the build. This meant
    that when setuptools was forgotten to be added to the build, the build
    and installation would still succeed because of this package from the
    hook. During runtime (and cross-compilation) one would notice the
    missing package.

 pkgs/development/interpreters/python/hooks/default.nix                 | 3 +--
 .../interpreters/python/hooks/python-catch-conflicts-hook.sh           | 2 +-
 pkgs/development/interpreters/python/mk-python-derivation.nix          | 2 +-
 3 files changed, 3 insertions(+), 4 deletions(-)
```
1. Which took long enough, had to rebuild `llvm` and `rust` a couple of times…
