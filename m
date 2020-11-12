From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Thu, 12 Nov 2020 18:52:20 +0000
Message-ID: <101786.c726270697@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#issuecomment-726270697
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my delayed reply (I'm a bit behind and only briefly glanced over the diff so far).

> Or better yet, package the LLVM revisions that Chromium distributes that way we don't rely on unverified binaries.

Yes, we should avoid unverified binaries and build as much from source as possible (personally I'm completely against pre-built binaries).

> 1. Should I create a completely new directory in llvmPackages for chromium builds?

Good question :o IIRC Chromium uses LLVM master, I'm not sure how often they update it though.
https://chromium.googlesource.com/chromium/src/+/master/docs/clang.md states:
> It's just upstream clang built at a known-good revision that we bump every two weeks or so.

First, I'd hope they don't update LLVM during patch releases for the stable channel (though IIRC it doesn't take that long to compile, especially vs. Chromium of course). But at least for Chromium dev the LLVM is probably bumped every two weeks and might be enough ahead of the one for the stable channel that it causes problems (i.e. doesn't build). So we could introduce `pkgs/development/compilers/llvm/latest` but `pkgs/development/compilers/llvm/chromium` might be more appropriate.

In any case we should also involve the LLVM maintainers regarding this (IIRC they also considered switching to the monorepo build). Another problem is that the LLVM will probably break after some new updates for the beta/dev channel and we should have a dedicated maintainer to take care of this (I'm already busy enough with Chromium :o).
