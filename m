From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 19:34:38 +0000
Message-ID: <176998.c1151540258@nixpkgs.nixlore.dev>
In-Reply-To: <176998@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#issuecomment-1151540258
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, let me summarize where things appear to stand here.  Whereas:

1. This PR is not mergeable with the current approach, mainly because it would require an impractical amount of hand maintenance.  I have closed it.
2. The most viable strategy for getting a long-term-maintainable built-from-source `purescript` in nixpkgs seems to be implementing `cabal2nix cabal.project.freeze`, which would run `cabal2nix cabal://package-version` for each `(package,version)` pair in the freeze file.  Then the nixpkgs `purescript` expression would have an `update.sh` script that simply fetches the source, runs `cabal update; cabal freeze; cabal2nix cabal.project.freeze`.  This style of nixpkgs packaging would be considered explicitly less desirable than integration into `haskellPackages`, to be tolerated only as a last resort -- as a slightly-less-awful alternative to `patchelf`-binary-repacking packaging.
3. As [mentioned earlier](https://github.com/NixOS/nixpkgs/pull/176998#discussion_r893212674), all of the above is moot unless I personally am willing to be the maintainer of the resulting purescript expression, and take responsibility for ensuring that it continues to be buildable and up-to-date.  I would be happy to do this if purescript-native and purenix are things I am using on a regular basis.  However I haven't spent much (or really, any) time using these two tools because the target computing environment I have in mind has requirements (mainly honoring overlays which add patches and change `stdenv`) that `patchelf`-binary derivations can never satisfy.  I wanted to make sure that a purescript expression that meets these requirements was possible before investing effort in learining purescript.  Now that I know it is possible, I can invest that effort.

Now therefore:

1. It will take a month or two before I know for sure if we will be adopting purescript-family tooling for long-term use.  So, that's probably the timeframe in which you'll hear from me again about this.
2. In the meantime, I would appreciate feedback on whether or not (2) is an acceptable feature for `cabal2nix` to have (obviously I would write the implementation).
