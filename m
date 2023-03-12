From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfsUnstable: increase compatiblity range (to linux 6.2)
Date: Sun, 12 Mar 2023 18:39:35 +0000
Message-ID: <220882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220882
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Not my best work, but I tried to properly test it.

###### Things done

Tested in my system:

```console
╰─λ uname -a
Linux desktop 6.2.5-lqx3 #1-NixOS ZEN SMP PREEMPT_DYNAMIC Tue Jan  1 00:00:00 UTC 1980 x86_64 GNU/Linux
```

Tested with (with this branch):
```
╰─λ nix-build -A nixosTests.zfs.unstable
...
machine # [    4.620266] systemd[1]: Finished Import ZFS pool "forcepool".
machine # [    4.622065] systemd[1]: Mounting /forcepool...
machine # [    4.637810] systemd[1]: Mounted /forcepool.
(finished: must succeed: systemctl start forcepool.mount, in 0.31 seconds)
machine: must succeed: mount | grep forcepool
(finished: must succeed: mount | grep forcepool, in 0.01 seconds)
(finished: subtest: boot.zfs.forceImportAll works, in 5.70 seconds)
(finished: run the VM test script, in 29.05 seconds)
test script finished in 29.06s
cleanup
kill machine (pid 105)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/bin/python3.10)
(finished: cleanup, in 0.04 seconds)
kill vlan (pid 7)
/nix/store/xsv18akj3yzahwlpki6akk16vsmzhval-vm-test-run-zfs-unstable
```

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220882
base-commit: c195b7b07def77156b0d41c5f8ca76c1b77d05db
