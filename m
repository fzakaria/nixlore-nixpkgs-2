From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: fails to use gstreamer
Date: Sat, 21 Jan 2023 14:42:42 +0000
Message-ID: <207641.c1399264094@nixpkgs.nixlore.dev>
In-Reply-To: <207641@nixpkgs.nixlore.dev>
References: <207641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207641#issuecomment-1399264094
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried another thing: [previously, Bottles was "wrapped" by `steam-run`](https://github.com/NixOS/nixpkgs/blob/f560c82d84ce69552e5be47a6b1b46520c77e61e/pkgs/applications/misc/bottles/default.nix).

Trying this again (and adding `gst_all_1.gst-plugins-base`), the audio in Oblivion's main menu works.
If you want to test this out, [there it is](https://github.com/SuperSamus/nixpkgs/tree/bottles-audio-working).
```
nix-build -A bottles-unwrapped https://github.com/SuperSamus/nixpkgs/archive/caf47ae4f818862c4e8ae95bf3d51b7f83328337.zip
```

I can't figure out what special ingredient `steam-run` uses to make it work.
