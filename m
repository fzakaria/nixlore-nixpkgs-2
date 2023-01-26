From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: doesn't do anything
Date: Thu, 26 Jan 2023 09:39:11 +0000
Message-ID: <210018.c1404753966@nixpkgs.nixlore.dev>
In-Reply-To: <210018@nixpkgs.nixlore.dev>
References: <210018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210018#issuecomment-1404753966
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if there are binary dependencies that we missed during packaging, I would be happy to add those, see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/games/steamtinkerlaunch/default.nix#L39). that said, we do already have `xdotool` included in that set, so I wager something us up with this dependency check.

EDIT: upon review, the dependency check seems to be working with `makeWrapper` as expected. if I can get some more logs about what is breaking wrt `xdotool` that may be able to narrow down exactly what is failing.

> @jakehamilton those things are in our wrapper which was what I symlinked.

that said, there may be some system level things that cannot be done as part of the derivation, and that would be the point at which we need to build a nixos module. assuming the symlink is the only way to solve this, there is no way for create it as part of a derivation in ` /Volumes/Games/Steam/compatibilitytools.d/SteamTinkerLaunch/steamtinkerlaunch`, but nixos modules can; similar to the difference between packaging wordpress and standing up a wordpress webserver.
