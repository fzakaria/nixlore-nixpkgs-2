From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add `nixos-rebuild repl`
Date: Sun, 10 Dec 2023 05:24:51 +0000
Message-ID: <242539.c1848862922@nixpkgs.nixlore.dev>
In-Reply-To: <242539@nixpkgs.nixlore.dev>
References: <242539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242539#issuecomment-1848862922
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If no `--flake` argument is given, and in my case there is no `/etc/nixos` directory, and my system's flake is located in a non trivial path, I get into a repl, and no nice "message of the day" is presented. Would it be possible to fix that?

It may be.
In non-flakes, the `nixos-rebuild` command and its expressions take input from `NIX_PATH` and such, so `-I nixos=config=~/nixos/foo.nix` should just work as usual.

As for the motd, it's quite specific to how the flakes-based repl works. Perhaps things could be refactored a bit, but I can't do it now. I don't think this should be considered a blocker.
