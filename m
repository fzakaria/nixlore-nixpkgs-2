From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: config is seemingly garbage-collected
Date: Thu, 11 Jan 2024 22:04:25 +0000
Message-ID: <169733.c1888041414@nixpkgs.nixlore.dev>
In-Reply-To: <169733@nixpkgs.nixlore.dev>
References: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-1888041414
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have all of my VM's journald logs piped to a Loki instance, so even if the journal's been rotated I should be able to go back and grab anything from recent history.

But `journalctl -t nixos` appears to go back a few years. Earliest entries are deploying 21.11, but the most recent entry is from November 5th, which is before I switched to 23.11. Around that timeframe I switched from using Colmena to using `nixos-rebuild` with `--target-host`. Is it possible that such deployments don't get logged? `/nix/var/nix/system` ultimately points to a 23.11 profile that isn't mentioned in the `-t nixos` logs, so the deployment definitely did work.

With the `-u nextcloud-setup` logs the December 7th invocation does a whole upgrade run and ultimately says that it deactivated successfully.

Yeah, this feels like something that should be put somewhere like `/run` and just generated every boot.
