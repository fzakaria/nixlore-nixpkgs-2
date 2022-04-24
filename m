From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild test leaves around result link with a flake configuration
Date: Sun, 24 Apr 2022 21:46:59 +0000
Message-ID: <170000.c1107924440@nixpkgs.nixlore.dev>
In-Reply-To: <170000@nixpkgs.nixlore.dev>
References: <170000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170000#issuecomment-1107924440
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have some commits in `nixos-rebuild` but I am no maintainer.

Sorry! I looked at the 21.11 tree and there was no maintainer listed yet (should have looked in master) so I just picked the most recent committer.

> The reasoning seems to be that since `test` does not touch the profiles unlike the other commands, it must create its own garbage-collector root.

IMHO that is pretty annoying behavior, since I use `test` frequently to test small changes to my configuration, pretty often also from different directories, so I end up having result symlinks all over my configuration which I then have to manually remove.
Also, _does_ it have to create its own garbage-collector root? If you mean, to prevent accidentally collecting the currently running system, I assumed that that's what /nix/var/nix/gcroots/current-system is for, to prevent exactly that.
