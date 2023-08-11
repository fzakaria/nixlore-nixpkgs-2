From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Fri, 11 Aug 2023 23:34:42 +0000
Message-ID: <239450.c1675523341@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1675523341
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These have been growing stale so let's review.

Breakout common `fpattern` dependency
-------------------------------------------------------
* [Requested here](https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1246662816)
* [Implemented here](https://github.com/NixOS/nixpkgs/pull/240569)
* [Challenged here](https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1647327751)
* [Defended here](https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1673757779)

I doubt it will be used beyond these two titles as it is odd code, however it is already packaged so reverting seems counter-productive. Is this a merge blocker?

Rename fallout-ce to fallout1-ce
-------------------------------------------
* [Requested here](https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1673757779)

I am against this as it diverges from upstream, indeed the upstream repos are named `fallout1-ce` and `fallout2-ce`, but the binaries within are named `fallout-ce` and `fallout2-ce`. This is in line with their original release. The game is named [Fallout](https://www.imdb.com/title/tt0134648/), not Fallout 1. `nixpkgs` does not call Doom `doom1`.

Merge into a single derivation
----------------------------------------
* Requested [here](https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1647325155) and [here](https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1673757779)

Note: I am assuming, based on the `mpd` suggestion that a single derivation was what was meant.

I am strongly against merging 1 & 2 into a single derivation.
1. They are separate upstream, we do not know how they intend to diverge
3. They are already slightly different (zlib dependency)
4. The games themselves are entirely different SKUs
5. `mpd` as the example, still only pulls from one repo, the fallouts are different repos.

I suggest instead that we create a `pkgs/games/fallout` directory with the two derivations inside, similar to `quake3`.

```
$ ls nixpkgs/pkgs/games/quake3/
content  ioquake  quake3e  wrapper
```

More arguments against a single derivation:
* Quake 2 and 3 are different derivations. Perhaps one could argue the underlying engines are different enough to warrant this.
* The `alephone` implementations of Marathon and Marathon-Durandal, are different derivations, but are in fact a unified engine for [multiple games](https://alephone.lhowon.org/scenarios.html)

The game requires some setup
------------------------------------------
Mentioned several times. These games, like several others in `nixpkgs` require external non-distributable assets.

Upstream's intention is for the binary to be a drop-in replacement for the original binary in the game's installation folder. The [upstream instructions](https://github.com/alexbatalov/fallout1-ce#linux) are quite clear, 'install' the game through Wine or similar and drop in the replacement binary. It will search the working directory for the game assets. It's not clear to me that we should be prescriptive as to where the user places these assets, though the `~/.local` suggestion is sensible.

A further complication that upstream addresses is that different releases of the game will have different asset names, made more troublesome on a modern FS due to FAT's case-insensitivity. 

Upstream's guidance is to either rename the files to be as expected or to set the paths in the game's config file.

The question before us seems to be: How much should we smooth out the experience of using this package, beyond what upstream has done?

I think the only reasonable answer is "as little as possible" since such work ultimately should be a PR to upstream. However the silent failure is definitely something we can improve.

I suggest instead a simple wrapper that checks for the default asset files (perhaps in the PWD and a defined `~/.local` dir) and exits with a helpful message and link to the official documentation if not found ([suggested here](https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1630801264)).

I suggest that such a wrapper follow in a future PR as there is clearly interest in this as-is.

Improve the long-description
---------------------------------------
No objections, some suggestions given in the thread.


Apologies if I missed any feedback here, please let met know.
