From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: unstable-2022-08-23 -> 0.2.0
Date: Sun, 25 Dec 2022 06:41:47 +0000
Message-ID: <207094.c1364634348@nixpkgs.nixlore.dev>
In-Reply-To: <207094@nixpkgs.nixlore.dev>
References: <207094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207094#issuecomment-1364634348
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we could improve this by just stuffing all the cursors into a single derivation -- is there any strong argument for separating them as done currently? I wouldn't say that cursors are too big, but maybe I'm wrong.

There was some discussion that led to this decision in #195221. TLDR; all the cursors were originally in a single derivation, but the total size was fairly large at around [500MB (comment)](https://github.com/NixOS/nixpkgs/pull/195221#issuecomment-1280472719), so the consensus was to split the package into multiple outputs. The [comixcursors](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/icons/comixcursors/default.nix) package does the same thing as well ([init PR](https://github.com/NixOS/nixpkgs/pull/160069)), which is actually what I based this package on.

> I built it to see that the resulting folder was empty... that just seems very bad UX wise.

Yeah, unfortunately there doesn't seem to be a way around that. `mkDerivation` expects the `out` output to exist, even if it isn't needed in a package like this, hence the `mkdir -p "$out"` in the install phase and the empty resulting folder. This is a known issue (#16182), but sadly there hasn't been a solution yet.
