From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Mon, 03 Mar 2025 20:57:16 +0000
Message-ID: <206467.c2695518142@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-2695518142
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# state management
State management has always been a difficult problem to solve, and I think nix and nixos is uniquely equiped to handle this elegantly.
Generally speaking I think this whole problem boils down to a couple things.
1. Scope of responsability
2. the .old / .new management schemes

As an enterprise sysadmin consultant I have worked with a number of different backup/state/high availability technologies.
They all do the same thing at different scopes and time costs.

Backups ensure that if all hell breaks loose we still have our data and can bring things back to 100% if needed.
Stateful Backups are like Changed Block Tracking in hypervisors, Copy on Write, snapshots, Write Ahead Logs, etc.
High Availability ensures that despite failure redundant systems ensure that we are still live.

The scope of responsability in my opinion for nix is in alerting a user to the risks with a lack of having these and providing tooling to make it easier to handle.
it could look something like services.*.state = { ha=false; backup=(config.services.rsyncd.enable && config.services.zfs.autoSnapshot.enable); }
This leaving the user responsable for ensuring they have these in place.
Where we can, we should have defaults like so:

```nix
services.postgresql.enable = true;
services.postgresql.state = {
  ha = (if ( config.postgresqlWalReceiver == null) then false else true; );
  backup = (if (config.postgresql.settings.archive_command == null) then false else true; );
  };
```
We could also include services.*.state.recovery = (someModule/script that handles the recovery process declaratively)
recovery should probably be a package that outputs a script that can take a user's input for time information or other imperitive parameters.

We can add warnings to configs that don't have ha/backup/recovery = true; and tell users that they should either configure them, or set them to true to silence warnings.

Whether we like it or not there is always a possibility of stateful data becoming corrupt. Making nix try to handle the intricate failures is a losing battle.
We should make nix handle this agnostically to stateful data in that the user is responsable and nix provides the tooling to handle it.

# state migrations
It should be noted I don't disagree nix should at the very least attempt stateful migrations. I think the system.stateVersion = ""; is a bit cludgy and we should at least have a better stateful tracker probably built into the activation scripts

for ex. we can evaluate pkgs.postgresql.version in the current services.postgresql.package and determine the current postgresql version running with psql --version and then select a pkgs.postgresqlMigration16_17 for the upgrade and run that, then upon exit 1 run pkgs.postgresqlMigration17_16 and upon exit 0/1 warn the user that they are on their own and show them the tooling they have to get back to working state.
