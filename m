From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Thu, 10 Aug 2023 19:05:42 +0000
Message-ID: <239450.c1673757779@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1673757779
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had tried myself to package fallout-ce, turns out that effort was useless.
I would personally suggest naming it fallout1-ce, because it's more consistent with fallout2-ce. I must say I had renamed the binary to fallout1-ce too.

For reference my stuff, but yours is better anyway:
https://0x0.st/H_tq.nix fallout1-ce.nix
https://0x0.st/H_tb.patch cmake-dont-fetch-deps.patch

In my case I had only considered fallout1-ce, but it's probably better to package fpattern as you did because that way it is built only once and not twice.

> I have a couple of comments:
> 
>     1. openmw will look for its data files in a fixed, known path. If `fallout-ce` doesn't do that, I suggest creating an unwrapped version that used as input for a wrapper that also takes the assets.
fallout1-ce only looks for data in the current directory. So yes I would also go for a wrapper, though I would make a simple one that just changes the current directory to ~/.local/share/fallout1-ce.

>     2. fallout-ce and fallout2-ce should absolutely be combined. `callPackages` is your friend here. Take a look at `mpd` as an example showing how to do that.
Totally agree here. I would like to do that myself if I can. Would need to do a PR for the PR ;) I wonder how to do that.

> Furthermore, I would probably have pulled in `fpattern` locally rather than "polluting" the global namespace as it's local to these 2.

Maybe some other project that hasn't be packaged yet uses it ? I would rather say remove it from the global namespace if a conflict ever occurs. In that case though I could still keep fpattern as a package, but as one that only fallout1-ce and fallout2-ce would see and that wouldn't be exported, meaning it wouldn't be declared in top-level/all-packages.nix
