From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: remove `machine` syntax sugar
Date: Sun, 03 Apr 2022 13:59:30 +0000
Message-ID: <165035.c1086875143@nixpkgs.nixlore.dev>
In-Reply-To: <165035@nixpkgs.nixlore.dev>
References: <165035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165035#issuecomment-1086875143
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aa0f27abb06ca66a1dc99493ada65e2bbd6000c9 broke the `boot.biosCdrom` test:

```
$ nix build .#nixosTests.boot.biosCdrom -L
nixos-test-driver-boot-bios-cdrom> start all VLans
nixos-test-driver-boot-bios-cdrom> (finished: start all VLans, in 0.00 seconds)
nixos-test-driver-boot-bios-cdrom> additionally exposed symbols:
nixos-test-driver-boot-bios-cdrom>     ,
nixos-test-driver-boot-bios-cdrom>     ,
nixos-test-driver-boot-bios-cdrom>     start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine
nixos-test-driver-boot-bios-cdrom> /nix/store/hxik5rb5m5v08ygzj1vhx3xh6g8lxy3x-nixos-test-driver-boot-bios-cdrom/test-script:1:1 undefined name 'nodes'
nixos-test-driver-boot-bios-cdrom> /nix/store/hxik5rb5m5v08ygzj1vhx3xh6g8lxy3x-nixos-test-driver-boot-bios-cdrom/test-script:8:1 undefined name 'machine'
nixos-test-driver-boot-bios-cdrom> /nix/store/hxik5rb5m5v08ygzj1vhx3xh6g8lxy3x-nixos-test-driver-boot-bios-cdrom/test-script:9:1 undefined name 'machine'
nixos-test-driver-boot-bios-cdrom> /nix/store/hxik5rb5m5v08ygzj1vhx3xh6g8lxy3x-nixos-test-driver-boot-bios-cdrom/test-script:10:1 undefined name 'machine'
nixos-test-driver-boot-bios-cdrom> /nix/store/hxik5rb5m5v08ygzj1vhx3xh6g8lxy3x-nixos-test-driver-boot-bios-cdrom/test-script:13:5 undefined name 'machine'
nixos-test-driver-boot-bios-cdrom> /nix/store/hxik5rb5m5v08ygzj1vhx3xh6g8lxy3x-nixos-test-driver-boot-bios-cdrom/test-script:14:5 undefined name 'machine'
nixos-test-driver-boot-bios-cdrom> /nix/store/hxik5rb5m5v08ygzj1vhx3xh6g8lxy3x-nixos-test-driver-boot-bios-cdrom/test-script:16:1 undefined name 'machine'
```

Any idea what is going wrong here?
