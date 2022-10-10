From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/profiles/base.nix: omit zfs if unavailable
Date: Mon, 10 Oct 2022 23:52:09 +0000
Message-ID: <194150.c1273920156@nixpkgs.nixlore.dev>
In-Reply-To: <194150@nixpkgs.nixlore.dev>
References: <194150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194150#issuecomment-1273920156
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks eval on unstable-small.

```
{UNKNOWN}: aggregate job ‘tested’ failed with the error: nixos.tests.installer.separateBoot.x86_64-linux: error: undefined variable 'config'

       at /nix/store/c1g7nvbqzsfl4biyvmi0jkrbkd1c17xg-source/nixos/modules/profiles/base.nix:56:65:

           55|     [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" ] ++
           56|     lib.optional (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) "zfs";
             |                                                                 ^
           57|
nixos.tests.installer.lvm.x86_64-linux: error: undefined variable 'config'

       at /nix/store/c1g7nvbqzsfl4biyvmi0jkrbkd1c17xg-source/nixos/modules/profiles/base.nix:56:65:

           55|     [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" ] ++
           56|     lib.optional (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) "zfs";
             |                                                                 ^
           57|
nixos.tests.installer.simple.x86_64-linux: error: undefined variable 'config'

       at /nix/store/c1g7nvbqzsfl4biyvmi0jkrbkd1c17xg-source/nixos/modules/profiles/base.nix:56:65:

           55|     [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" ] ++
           56|     lib.optional (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) "zfs";
             |                                                                 ^
           57|
nixos.tests.boot.biosCdrom.x86_64-linux: error: undefined variable 'config'

       at /nix/store/c1g7nvbqzsfl4biyvmi0jkrbkd1c17xg-source/nixos/modules/profiles/base.nix:56:65:

           55|     [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" ] ++
           56|     lib.optional (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) "zfs";
             |                                                                 ^
           57|
nixos.iso_minimal.x86_64-linux: error: undefined variable 'config'

       at /nix/store/c1g7nvbqzsfl4biyvmi0jkrbkd1c17xg-source/nixos/modules/profiles/base.nix:56:65:

           55|     [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" ] ++
           56|     lib.optional (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) "zfs";
             |                                                                 ^
           57|
 at /nix/store/yi625cadgqpikk21cys15minw5ppz9zq-hydra-perl-deps/lib/perl5/site_perl/5.34.1/Catalyst/Model/DBIC/Schema.pm line 526
```

https://hydra.nixos.org/jobset/nixos/unstable-small#tabs-errors
