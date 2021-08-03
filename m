From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos postgresql-backup: add `compression` option
Date: Tue, 03 Aug 2021 21:09:26 +0000
Message-ID: <132593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132593
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This option allows basic configuration of the compression technique used in the backup script. Specifically it adds `none` and `zstd` as new alternatives, keeping `gzip` as the default.

FWIW I ended up using "none" since it works relatively well with btrfs with compression enabled and it works _much_ better with Borg backup deduplication. I only have a tiny database though:

``` console
# for f in all.sql* ; do echo ; echo $f; compsize $f ; done

all.sql
Type       Perc     Disk Usage   Uncompressed Referenced
TOTAL       20%      1.7G         8.2G         8.2G
zstd        20%      1.7G         8.2G         8.2G

all.sql.gz
Type       Perc     Disk Usage   Uncompressed Referenced
TOTAL       99%      1.5G         1.5G         1.5G
none       100%      1.5G         1.5G         1.5G
zstd        33%      556K         1.6M         1.6M

all.sql.zstd
Type       Perc     Disk Usage   Uncompressed Referenced
TOTAL       99%     1022M        1022M        1022M
none       100%     1022M        1022M        1022M
zstd        82%      316K         384K         384K
```

On a system with no file system compression I would recommend zstd.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132593
base-commit: ea78c0ca73b91e5bf389d1afa4dc76c02a7bfdd7
