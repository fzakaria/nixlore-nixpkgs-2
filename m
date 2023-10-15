From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Sun, 15 Oct 2023 07:30:05 +0000
Message-ID: <257692.r1678707441@nixpkgs.nixlore.dev>
In-Reply-To: <257692@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#pullrequestreview-1678707441
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've played with this a bit, rebased and added a few commits in https://github.com/martinetd/nixpkgs/commits/anki-sync-server-nixos

I didn't have anywhere to cmment individually, but this is missing adding the module to `nixos/modules/module-list.nix` ( https://github.com/martinetd/nixpkgs/commit/ccfbafec405b4671a384db348fdde3e69b91fa9d ); which makes this hard to use :) Took me a while to understand why test didn't find `services.anki-sync-server` !

I've added a nixosTests and switched to the pending anki-sync-server binary; not quite sure what to do order-wise here wrt this PR, but it's identical to anki --syncserver so this is probably fine to do later.
(We might want to change `services.anki-sync-server.package` in favor of something like `server_command` that'd be either `"${pkgs.anki}/bin/anki --syncserver"` or `"${pkgs.anki-sync-server}/bin/anki-sync-server"` ...)

~~The added test *needs* the 23.10beta6 update because anki's internal changed a tiny little bit (at least `col.sync_collection(login, False)` needs to be changed to `col.sync_collection(login)` for 2.1.66); I think rest would work)~~
The tests need updating for 23.10 so I've split the test commit and its update as we probably don't want to wait for anki update (the anki-sync-server package looks like it'll get in fast enough to use)


Last would be to really decide how we want the modules to evolve.
Keeping both services.ankisyncd and services.anki-sync-server might seem good at first but data migration will be a pain later because we'll have users with data in either directory: I'd be in favor of replacing services.ankisyncd with this, keeping just the data path working as said last week.

WDYT?
