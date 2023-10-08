From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Sun, 08 Oct 2023 16:33:00 +0000
Message-ID: <236729.c1752100067@nixpkgs.nixlore.dev>
In-Reply-To: <236729@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#issuecomment-1752100067
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it took me some time to reply. I think some of my comments make more sense if I can refer to my own ZFS backup scheme, which I spent way too much time working out and refining over the last years, but which I think has reached relative maturity by now. So I took another significant chunk of time to refactor and document it before now making it public.

I want a backup scheme where compromised hosts can't poison any previously backups on the other hosts involved (e.g., an attacker-owned production server can't delete any backups made before, and an attacker-owned backup target can't affect the backup sources more than that host simply failing).

Most crucial for that is that SSH users (for which some other system has the SSH key) can not have the `destroy` permission (and I think this also applies to a large extend to a local target user when pulling, but that is not the scenario I use).
One side of the send/receive not being able to destroy any snapshots at all is quite a pain, especially if you want to support backup forwarding and hosts that do not reliably or permanently have internet.
Not needing to worry about any local users, at least, is nice, so I quite appreciate this PR.

I say this mostly relating to the side discussions we have here:
* remote host packages (https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1329375132): I actually even force the remote user to run a [specific command](https://github.com/NiklasGollenstede/nix-wiplib/tree/master/modules/services/zfs/utils/ssh-command-filter.sh), which filters the remote syncoid's `SSH_ORIGINAL_COMMAND` and provides the necessary packages (`mbuffer`) to run it.
* `destroy` permission on the receiving side (https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1329630660): I use `--no-sync-snap` or `--keep-sync-snap(-target)`, some patches to syncoid, and periodic cleanup jobs run locally on the target side to avoid giving the remote/receiving user the `destroy` permission.

If you are interested, and I would certainly appreciate comments and opinions, this is all explained in more detail and implemented [here](https://github.com/NiklasGollenstede/nix-wiplib/tree/master/modules/services/zfs/README.md).
