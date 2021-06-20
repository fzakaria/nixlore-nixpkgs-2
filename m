From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Sun, 20 Jun 2021 13:33:41 +0000
Message-ID: <127245.c864556034@nixpkgs.nixlore.dev>
In-Reply-To: <127245@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#issuecomment-864556034
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I think this is a mergeable state now, although I still have a few concerns maybe the reviewers can help with:

This PR adds a [SnapRAID](https://snapraid.it) module to NixOS. It will run `snapraid scrub` and `snapraid sync` at user-defined intervals, and if there is a sync in progress a scrub will wait for it to finish (but not vice versa). The amount and age of files scrubbed is configurable. By default `snapraid touch` is used to set the sub-second timestamp before each sync.

The two tasks are run at low i/o and CPU priority, and have various hardening options mostly inspired by [borgmatic](https://github.com/witten/borgmatic/blob/b37dd1a79e5a992325080f232ebd039be5742792/sample/systemd/borgmatic.service).

This module is also able to generate the `/etc/snapraid.conf` file.

Ping SnapRAID maintainer @makefu to see if they have any feeback

Possible issues:
- I'm not sure `modules/tasks` is the best folder, `services/backup` might be more appropriate?
- `snapraid-sync` will fail if `snapraid-scrub` is running, but it should be more common to run sync before scrub
- The i/o and CPU are set to the lowest non-idle priority, but perhaps they should be little higher so there is still room for users to run processes at an even lower priority (or it should be configurable?)
- I think the config generation code may be a little unclear, maybe some more experienced Nix users can chime in with possible improvements
