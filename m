From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zrepl: init
Date: Sun, 21 Feb 2021 04:07:22 +0000
Message-ID: <113090.c782793047@nixpkgs.nixlore.dev>
In-Reply-To: <113090@nixpkgs.nixlore.dev>
References: <113090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113090#issuecomment-782793047
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran this on a test dataset and it seems to work fine.
```
$ zfs list tank/test -t snapshot -r
tank/test@zrepl_snapjob_20210221_014828_000       148K      -      196K  -
tank/test@zrepl_snapjob_20210221_020328_000         0B      -      236K  -
tank/test@zrepl_snapjob_20210221_021828_000         0B      -      236K  -
tank/test@zrepl_snapjob_20210221_023328_000         0B      -      236K  -
tank/test@zrepl_snapjob_20210221_024828_000         0B      -      236K  -
tank/test@zrepl_snapjob_20210221_030328_000         0B      -      236K  -
tank/test@zrepl_snapjob_20210221_031828_000         0B      -      236K  -
tank/test@zrepl_snapjob_20210221_033328_000         0B      -      236K  -
tank/test@zrepl_snapjob_20210221_034512_000         0B      -      236K  -
tank/test@zrepl_snapjob_20210221_035012_000         0B      -      236K  -
tank/test@zrepl_snapjob_20210221_035512_000         0B      -      236K  -
tank/test/dir@zrepl_snapjob_20210221_015328_000     0B      -      196K  -
tank/test/dir@zrepl_snapjob_20210221_021828_000     0B      -      196K  -
tank/test/dir@zrepl_snapjob_20210221_023328_000     0B      -      196K  -
tank/test/dir@zrepl_snapjob_20210221_024828_000     0B      -      196K  -
tank/test/dir@zrepl_snapjob_20210221_030328_000     0B      -      196K  -
tank/test/dir@zrepl_snapjob_20210221_031828_000     0B      -      196K  -
tank/test/dir@zrepl_snapjob_20210221_033328_000     0B      -      196K  -
tank/test/dir@zrepl_snapjob_20210221_034512_000     0B      -      196K  -
tank/test/dir@zrepl_snapjob_20210221_035012_000     0B      -      196K  -
tank/test/dir@zrepl_snapjob_20210221_035512_000     0B      -      196K  -
```
with config:
```nix
{ lib, ... }:
{
  services.zrepl = {
    enable = true;
    settings = {
      global = {
        logging = [{
          type = "syslog";
          level = "info";
          format = "human";
        }];
      };

      jobs = [
        {
          name = "snapjob";
          type = "snap";
          filesystems = {
            "tank/test<" = true;
          };

          snapshotting = {
            type = "periodic";
            interval = "5m";
            prefix = "zrepl_snapjob_";
          };

          pruning = {
            keep = [
              {
                type = "grid";
                regex = "^zrepl_.*";
                grid = lib.concatStringsSep " | " [
                  "3x5m" # 3 buckets of 1 snapshot every 5 minutes (15 minutes total)
                  "16x15m" # 16 buckets of 1 snapshot every 15 minutes (4 hours total)
                  "6x4h" # 6 buckets of 1 snapshot every 4 hours (1 day total)
                  "7x1d" # 7 buckets of 1 snapshot every 1 day (1 week total)
                  "4x1w" # 4 buckets of 1 snapshot every 1 week (~1 month total)
                  "12x30d" # 12 buckets of 1 snapshot every 30 days (~1 year total)
                  # (roughly) translated from znapzend config:
                  # plan = "15min=>5min,4h=>15min,1d=>4h,1w=>1d,1m=>1w,1y=>1m";
                ];
              }
            ];
          };
        }
      ];
    };
  };
}
```
One thing to keep in mind is that `zrepl` doesn't support `month` or `year` as an interval, so you must use something like `30d` or `365d` (or whatever conversion you prefer) in those cases.
