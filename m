From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/systemd): Add Persistent for services.
Date: Sun, 16 May 2021 18:10:25 +0000
Message-ID: <123158.c841854282@nixpkgs.nixlore.dev>
In-Reply-To: <123158@nixpkgs.nixlore.dev>
References: <123158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123158#issuecomment-841854282
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My end goal is just to enable Persistent for services.borgbackup.jobs, so whichever way is best to get that done I'm good with.

Looking through a number of nixos services, they already configure both their systemd services through `systemd.services` and timer through `systemd.services.<name>.startAt`.

Some examples of startAt:
* [borgbackup.jobs](https://github.com/NixOS/nixpkgs/blob/7974217f94c2970026c411d9234dbb47e93a7306/nixos/modules/services/backup/borgbackup.nix#L98), which passes through to `systemd.services`.
* [nix.gc](https://github.com/NixOS/nixpkgs/blob/7974217f94c2970026c411d9234dbb47e93a7306/nixos/modules/services/misc/nix-gc.nix#L56)
* [system.autoUpgrade](https://github.com/NixOS/nixpkgs/blob/7974217f94c2970026c411d9234dbb47e93a7306/nixos/modules/tasks/auto-upgrade.nix#L160)
* [zfs](https://github.com/NixOS/nixpkgs/blob/7974217f94c2970026c411d9234dbb47e93a7306/nixos/modules/tasks/filesystems/zfs.nix#L663)

For these modules, adding this option gives them an easy way to make use of persistent without rewriting their module.

In addition, it still takes a bit of dev work to take a nixos option, convert that into a string formatted for a systemd service or timer, then figure out what file to write that to so systemd picks it up. By using these options instead of directly writing the files, we can share that work between developers.

But at the same time, I'm not an expert on nixos, so I'll go along with whatever people think is best.
