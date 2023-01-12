From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: base installed tools should not be wrapped
Date: Thu, 12 Jan 2023 14:01:18 +0000
Message-ID: <209374.c1380398489@nixpkgs.nixlore.dev>
In-Reply-To: <209374@nixpkgs.nixlore.dev>
References: <209374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209374#issuecomment-1380398489
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They ignore users PATH priority and tool choice. If I have another compatible implementation in my PATH already or use a wrapper then they are overwritten. If there is no need to overlay a binary such fallback paths should be always suffixed. We had this problem with xdg-utils already and suffix is in most cases the correct choice.

I am pretty mixed on this one. On the one hand, sure some users may have configured `ssh` to their liking with builtin configuration options, but plenty of non-nixos systems also bundle fundamentally incompatible system utilities. I am concerned about assuming that an implementation is "compatible", simply because it is in `PATH`. Another situation is tools that both link against a shared object and shell out to an executable. In this case we pin to the nixpkgs version for the library, but defer to PATH for the binary.

> it makes delivering security updates for programs harder because they will trigger more rebuilds for more packages. See the recent openssh removal from rustPlatforms inner workings.

Mind giving a pointer to this?

> it will make using overlays harder because they would cause more rebuilds which are not justified.

IIUC, this issue is greater than just `PATH` wrapping, since updating a shared object dependency will trigger a similarly "unjustified build". If the old build could just reference the new, compatible library out of `/usr/lib/`, then a full rebuild would not be necessary.

> maybe we can implement this in a way to avoid rebuilding packages completely.

Yeah, I got this working a while back by doing all the `makeWrapper` stuff in a separate derivation that consumed the main one, but was cautioned that this would close to double the number of derivations in nixpkgs. If we are already paying that cost with `symlinkJoin` trick, it seems reasonable to have that derivation also setup `PATH` instead of using the main derivation's `installPhase`. I would even wager we could write it up such that the `mkDerviation` api need not change too much.

> Maybe saving phases to the nix store could help but that's in the work for a long time and will probably not ready in the next months.

Is there an thread tracking this? I would be keen to follow along.

> not every program works with wrapping and we are not there yet that the wrappers are completely hidden. Also we want to migrate to binary wrappers by default before starting with this.

Personal curiosity, but should we be using binary wrappers wherever possible today?

 > How about we expose the default path in top-level as some core package and advice people to install that on anything that is not a recent linux with gnu tools?

@roberth seemed amenable to even going so far as to offering pkgs install as part of the nix install process, over here: https://github.com/NixOS/nix/issues/7566#issuecomment-1374821066. Does somebody want to spawn that new issue, or should I?
