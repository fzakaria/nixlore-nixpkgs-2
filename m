From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Sun, 13 Aug 2023 10:47:22 +0000
Message-ID: <239450.c1676316813@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1676316813
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there strong feelings against pulling down one of archive.org's zips as part of the build process? I can find only one example of this in `nixpkgs` [here](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/games/wargus/default.nix)

Yes there are: https://github.com/NixOS/nixpkgs/issues/208078
I believe fetching the full game from archive.org, or anywhere else, would be illegal.
From what I've found this asset downloading was committed in https://github.com/NixOS/nixpkgs/pull/185319 for an update of the package, which made it a bit hidden I guess ?
Now I don't know if providing a script to download the assets from somewhere illegal is permitted ? In any case the assets would end up as a different package since you can get them from many sources, be it from Steam, archive.org or anywhere else.

My take on this again would be to also provide a wrapper that chdir into ~/.local/share/fallout-ce and documents this somewhere, because that's how many other programs do it: https://github.com/NixOS/nixpkgs/issues/208078#issuecomment-1366920345, I can also name OpenXcom, doom and quake ports, the Force Engine, gemrb, etc ... They normally all expect you to put the assets into some directory and read those at runtime.

Wargus was apparently an exception because it needs the assets at compile-time. sm64ex would be another such example.
