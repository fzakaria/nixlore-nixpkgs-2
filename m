From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrbk: settings option (in NixOS module) mishandles non-volume sections
Date: Wed, 12 Oct 2022 17:23:27 +0000
Message-ID: <195660.c1276502883@nixpkgs.nixlore.dev>
In-Reply-To: <195660@nixpkgs.nixlore.dev>
References: <195660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195660#issuecomment-1276502883
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining this -- I probably should have taken more time to look the implementation already in place.  That being said, I did experience a bug when migrating from a working `btrbk.conf` to the NixOS module (or at least it seems like a bug to me).

Under `services.btrbk.instances.btrbk.settings`, I have:
```nix
{
  transaction_log = "/var/log/btrbk.log";
  stream_buffer = "256m";
  snapshot_preserve_min = "2d";
  snapshot_preserve = "14d";
  target_preserve_min = "no";
  target_preserve  = "20d 10w";
  timestamp_format  = "short";
  volume = {
    "/mnt/btrfs_pool" = {
      snapshot_dir = "./snapshots";
      target = {
        "ssh://different_computer:22/mnt/btrfs_backup/btrbk/target" = {
          ssh_user = "root";
          ssh_identity = "/home/foobar/.ssh/id_rsa";
        };
      };
      subvolume = {
        "@nixos-root" = { };
        "@boot" = { };
      };
      snapshot_create = "always";
    };
  };
}
```
which generates
```
backend btrfs-progs-sudo
snapshot_preserve 14d
snapshot_preserve_min 2d
stream_buffer 256m
target_preserve 20d 10w
target_preserve_min no
timestamp_format short
transaction_log /var/log/btrbk.log
volume /mnt/btrfs_pool
 snapshot_create always
 snapshot_dir ./snapshots
 subvolume @boot
 subvolume @nixos-root
 target ssh://different_computer.lan:22/mnt/btrfs_backup/btrbk/target
  ssh_identity /home/foobar/.ssh/id_rsa
  ssh_user root
```
The above Nix config seems to imply that `target` should be applied to whole `volume` not just `subvolume @nixos-root`, but this is, in fact, what the generated config produces.  I might be missing something here.
