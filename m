From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has broken
Date: Sat, 07 Jan 2023 18:46:51 +0000
Message-ID: <208812.c1374571758@nixpkgs.nixlore.dev>
In-Reply-To: <208812@nixpkgs.nixlore.dev>
References: <208812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208812#issuecomment-1374571758
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriella439 `git bisect` gives a big clue:

3a46b467ace6c1f571e37269055bbbcb0b150cc3 is the first bad commit
```
commit 3a46b467ace6c1f571e37269055bbbcb0b150cc3
Author: Will Cohen <willcohen@users.noreply.github.com>
Date:   Tue Jul 19 14:40:30 2022 -0400

    emscripten: 3.1.15 -> 3.1.17

 pkgs/development/compilers/emscripten/default.nix  | 4 ++--
 pkgs/development/compilers/emscripten/package.json | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)
```
So my first hunch that is was the 9.2 migration was totally wrong.

Maybe it's:

> The type of time_t was restored 64-bit after being converted to 32-bit in 3.1.11. (https://github.com/emscripten-core/emscripten/pull/17401)
