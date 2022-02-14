From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.37.3 -> 2.37.4
Date: Mon, 14 Feb 2022 15:21:47 +0000
Message-ID: <159989.c1039212470@nixpkgs.nixlore.dev>
In-Reply-To: <159989@nixpkgs.nixlore.dev>
References: <159989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159989#issuecomment-1039212470
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As was mentioned in the nixos-security room, our `chsh` comes from the `shadow` package, so there is probably no imminent threat.

https://github.com/NixOS/nixpkgs/blob/007c8d90118b060556cebeb045b3cf1561650b1d/nixos/modules/programs/shadow.nix#L125

Though it begs the question, why on a distro where things are configured in a declarative fashion, `users.mutableUsers` defaults to `true`. I think that should be fixed. I know, the likely reason for this is `passwd` and the imperative way we set a root password during nixos-install.
