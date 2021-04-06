From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: init
Date: Tue, 06 Apr 2021 19:28:41 +0000
Message-ID: <118629.c814383175@nixpkgs.nixlore.dev>
In-Reply-To: <118629@nixpkgs.nixlore.dev>
References: <118629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118629#issuecomment-814383175
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!
I have a competing implementation here: https://discourse.nixos.org/t/btrfs-backup-tools-in-nixos/11364/3
I'm obviously biased but I think mine is more complete
- supports several configuration files, which is necessary to have snapshots at several frequencies
- sets systemd timers up
- supports serving snapshots via ssh
Also did you take into account that the order of options matters:
```
volume ssh://foo
 snapshot_dir var/lib/btrbk/remote
 target /archive/btrbk
 subvolume var/lib/bitwarden_backup
```
iirc target must appear before subvolume because otherwise, subvolume will use the target of the enclosing context. If you map it to the obvious nix, it fails because nix sorts keys alphabetically.

Your module also has advantages over mine:
- typechecking at evaluation time instead of build time
- it has a test !

Again, I'm obviously biased, but what would you think about taking my module and your test?
