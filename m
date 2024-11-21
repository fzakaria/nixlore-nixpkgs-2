From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: Add pre-switch checks
Date: Thu, 21 Nov 2024 20:55:48 +0000
Message-ID: <236375.r2452698816@nixpkgs.nixlore.dev>
In-Reply-To: <236375@nixpkgs.nixlore.dev>
References: <236375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236375#pullrequestreview-2452698816
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`switchTestNg` fails:

```console
vm-test-run-switch-test> machine # [   12.400333] nixos[1057]: finished switching to system configuration /nix/store/9658x4bx9cn567a04776bg9qwsbw95qr-nixos-system-other-test
vm-test-run-switch-test> (finished: must succeed: /nix/store/69vika84p4i1qpgvnqaqrmnd2hqr38dh-stderr-runner /nix/store/9658x4bx9cn567a04776bg9qwsbw95qr-nixos-system-other-test/bin/switch-to-configuration test, in 1.23 seconds)
vm-test-run-switch-test> subtest: pre-switch checks
vm-test-run-switch-test> machine: must succeed: /nix/store/69vika84p4i1qpgvnqaqrmnd2hqr38dh-stderr-runner /nix/store/9658x4bx9cn567a04776bg9qwsbw95qr-nixos-system-other-test/bin/switch-to-configuration check
vm-test-run-switch-test> machine # Usage: switch-to-configuration [check|switch|boot|test|dry-activate]
vm-test-run-switch-test> machine # check:        run pre-switch checks and exit
vm-test-run-switch-test> machine # switch:       make the configuration the boot default and activate now
vm-test-run-switch-test> machine # boot:         make the configuration the boot default
vm-test-run-switch-test> machine # test:         activate the configuration, but don't make it the boot default
vm-test-run-switch-test> machine # dry-activate: show what would be done if this configuration were activated
vm-test-run-switch-test> machine # 
vm-test-run-switch-test> machine: output:
vm-test-run-switch-test> Test "pre-switch checks" failed with error: "command `/nix/store/69vika84p4i1qpgvnqaqrmnd2hqr38dh-stderr-runner /nix/store/9658x4bx9cn567a04776bg9qwsbw95qr-nixos-system-other-test/bin/switch-to-configuration check` failed (exit code 1)"
vm-test-run-switch-test> cleanup
vm-test-run-switch-test> kill machine (pid 9)
vm-test-run-switch-test> qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/bin/python3.12)
vm-test-run-switch-test> kill vlan (pid 7)
vm-test-run-switch-test> (finished: cleanup, in 0.01 seconds)
error: builder for '/nix/store/541460imnjxn66pvfx3jiqp1gd43k9l0-vm-test-run-switch-test.drv' failed with exit code 1
```
