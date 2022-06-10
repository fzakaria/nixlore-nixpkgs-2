From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/borgbackup: Borgbackup retry
Date: Fri, 10 Jun 2022 11:16:08 +0000
Message-ID: <99196.c1152252553@nixpkgs.nixlore.dev>
In-Reply-To: <99196@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196#issuecomment-1152252553
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey, rebased.

I renamed `mkBacupTimers` to my original singular because the function never generates a config for more than one timer.

And I renamed `persistentTimer` to `persistent`, this is in line with other options, e.g. [nix.gc.persistent](https://nixos.org/manual/nixos/stable/options.html#opt-nix.gc.persistent), [system.autoupgrade.persistent](https://nixos.org/manual/nixos/stable/options.html#opt-system.autoUpgrade.persistent), [networking.dhcpcd.persistent](https://nixos.org/manual/nixos/stable/options.html#opt-networking.dhcpcd.persistent), and the `systemd.timers` terminology. I'm looking into how to generate a warning for this change now, so anyone who's set it knows to migrate.
