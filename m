From: "xunam" <xunam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user configuration broken after system update, makes session fail
Date: Mon, 01 Mar 2021 08:35:05 +0000
Message-ID: <114140.c787762881@nixpkgs.nixlore.dev>
In-Reply-To: <114140@nixpkgs.nixlore.dev>
References: <114140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114140#issuecomment-787762881
X-GitHub-Login: xunam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the source of the issue and the fact that this behaviour can be expected by someone with some knowledge of how Nix works. And certainly, having a clear concept of user environment that would include services etc while integrating with the Nix infrastructure, as home-manager tries to achieve as far as I understand, would be nice.

But I feel there is something more here, because using a tool as it is intended to be used leads to breakage. It is part of the design of systemd that a user can `systemctl --user enable` something, and it is to be expected that users will do this. Probably even more so in a multi-user system where the administrator chooses NixOS while users have no particular knowledge of it and just expect a working Linux environment. There are certainly even cases where user services are enabled by other tools than the command-line `systemctl` (GUIs probably do that sometimes). The issue does not occur for system-wide services both because `/etc/systemd` is read-only (so the command will fail) and because the administrator will use `/etc/nixos/configuration.nix` anyway.

I can imagine various ways to address the issue, but I don't know if any one of them is both doable and a good idea:
- make it so that created symlinks will point to `/run/current-system/...` instead of directly to the Nix store (could fix the issue in case of upgrades but not if a package happens to be uninstalled)
- issue a big warning when enabling user services (does not fix anything but the the user will be aware of potential problems)
- disable `systemctl --user enable` completely (feels a bit too radical)
- add an entry in `gcroots` when a link in created, the way `nix-build` does

Any thoughts on these options ?
