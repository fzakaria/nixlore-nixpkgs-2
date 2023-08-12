From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Sat, 12 Aug 2023 11:51:14 +0000
Message-ID: <239450.c1675872669@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1675872669
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## Rename fallout-ce to fallout1-ce
> 
>     * [Requested here](https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1673757779)
> 
> 
> I am against this as it diverges from upstream, indeed the upstream repos are named `fallout1-ce` and `fallout2-ce`, but the binaries within are named `fallout-ce` and `fallout2-ce`. This is in line with their original release. The game is named [Fallout](https://www.imdb.com/title/tt0134648/), not Fallout 1. `nixpkgs` does not call Doom `doom1`.

I agree, you convinced me on this.

> ## Merge into a single derivation
> 
>     * Requested [here](https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1647325155) and [here](https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1673757779)
> 
> 
> Note: I am assuming, based on the `mpd` suggestion that a single derivation was what was meant.

Ah I misunderstood that suggestion. What I wanted to suggest was not to make a single derivation. Because the build process is very similar, I wanted to suggest to move all the generic steps in a function in say `generic.nix` and it would then be called in `default.nix` for each fallout-ce version. For example like `sm64ex` and `fteqw` are doing it. In the case of `sm64ex` it handles 2 differents upstreams, but it doesn't matter since the build steps are similar. This would have avoided SuperSandro to review twice almost the same nix files ;)

> ## The game requires some setup
> 
> Mentioned several times. These games, like several others in `nixpkgs` require external non-distributable assets.
> 
> Upstream's intention is for the binary to be a drop-in replacement for the original binary in the game's installation folder. The [upstream instructions](https://github.com/alexbatalov/fallout1-ce#linux) are quite clear, 'install' the game through Wine or similar and drop in the replacement binary. It will search the working directory for the game assets. It's not clear to me that we should be prescriptive as to where the user places these assets, though the `~/.local` suggestion is sensible.
> 
> A further complication that upstream addresses is that different releases of the game will have different asset names, made more troublesome on a modern FS due to FAT's case-insensitivity.
> 
> Upstream's guidance is to either rename the files to be as expected or to set the paths in the game's config file.
> 
> The question before us seems to be: How much should we smooth out the experience of using this package, beyond what upstream has done?
> 
> I think the only reasonable answer is "as little as possible" since such work ultimately should be a PR to upstream. However the silent failure is definitely something we can improve.
> 
> I suggest instead a simple wrapper that checks for the default asset files (perhaps in the PWD and a defined `~/.local` dir) and exits with a helpful message and link to the official documentation if not found ([suggested here](https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1630801264)).

I suppose the right thing to do is that upstream implements that case insensitivity ?

I would also suggest putting the helpful message in longDescription, as you proposed previously.

And again we can just make 2 packages, one unwrapped and one with wrapper, to make everyone happy.
