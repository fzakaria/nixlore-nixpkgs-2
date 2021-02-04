From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Thu, 04 Feb 2021 22:45:43 +0000
Message-ID: <100655.c773652921@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-773652921
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> specifying the game compatibility tool as "steam linux runtime" (i believe this will use the steam scout runtime inside pressure-vessel?)

That's correct. If you run Steam with `PRESSURE_VESSEL_SHELL=instead` in the environment, you'll get an `xterm` in the Steam Runtime container instead of actually running the game, from which you can explore the container interactively, or run `"$@"` (with the quotes!) to get the game. The shell prompt and `/etc/os-release` indicate which container it is.

There are currently no native Linux games that run in soldier. I expect there will be eventually, but at the moment Steam assumes that native Linux is equivalent to the scout runtime (either the old `LD_LIBRARY_PATH` runtime, or the pressure-vessel container).

I'm surprised ballisticng doesn't identify the scout runtime as "SteamRT 1" or something like that - we put the right things in `/etc/os-release` so that OS detection should work.
