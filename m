From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.tests.lxd.aarch64-linux fails on hydra
Date: Tue, 26 Apr 2022 09:42:03 +0000
Message-ID: <170395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170395
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example https://hydra.nixos.org/build/174728144

This test has always been failing: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.lxd.aarch64-linux/all

From the logs:

```
machine: must succeed: lxc image import /nix/store/cafixfv42cfn63g8bbg592rxkrhnsmp9-lxd.tar.xz /nix/store/z3inz6kkrwj5nzn7d46av7iyfp7j926h-rootfs.tar.xz --alias alpine
machine # To start your first container, try: lxc launch ubuntu:20.04
machine # Or for a virtual machine: lxc launch ubuntu:20.04 --vm
machine # 
(finished: must succeed: lxc image import /nix/store/cafixfv42cfn63g8bbg592rxkrhnsmp9-lxd.tar.xz /nix/store/z3inz6kkrwj5nzn7d46av7iyfp7j926h-rootfs.tar.xz --alias alpine, in 2.94 seconds)
subtest: Containers can be launched and destroyed
machine: must succeed: lxc launch alpine test
machine # Error: Failed creating instance record: Requested architecture isn't supported by this host
machine: output: Creating test

Test "Containers can be launched and destroyed" failed with error: "command `lxc launch alpine test` failed (exit code 1)"
```

/cc @patryk27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170395
