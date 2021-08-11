From: "csinko" <csinko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user configuration broken after system update, makes session fail
Date: Wed, 11 Aug 2021 20:47:18 +0000
Message-ID: <114140.c897141162@nixpkgs.nixlore.dev>
In-Reply-To: <114140@nixpkgs.nixlore.dev>
References: <114140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114140#issuecomment-897141162
X-GitHub-Login: csinko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue myself and it took a while to figure out what was going on.  This issue goes beyond garbage collecting...

1. Build and add user service X version 1 to my nix environment which is preset enabled
2. Run `systemctl --user enable <service>` -> Symlink is created in `.config/systemd/user` DIRECTLY to service X version 1 unit derivation
3. Update user service X to version 2-> makes new derivation for user-units that `/etc/static/systemd/user` symlinks to.  This new derivation links to the new user service X version 2
4. When the nixos rebuild switch is executed, systemd reloads, but `.config/systemd/user` overrides `/etc/systemd/user` (which symlinks  to `/etc/static/systemd/user`, so systemd still runs my service X version 1 service, even though I updated to version 2.

The symlinks in `.config/systemd/user` should also be updated if the service has a new derivation IMO.  Otherwise, you are unexpectedly pinned to the old version unless you run `systemctl --user disable <service> && systemctl --user enable <service>` which is confusing.  The garbage collection will also break the system, as stated above, which is all the more reason to force an update here.
