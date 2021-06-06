From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Sun, 06 Jun 2021 12:20:12 +0000
Message-ID: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KVM should only be considered abailable if /dev/kvm exists and
is read-writable by the user that is trying to launch it.

The previous check for existance only had the consequence that
on some Linux distributions running VMs with Nix's QEMU only worked
if KVM was NOT installed.

See issue: https://github.com/NixOS/nixpkgs/issues/124371

---

To test this change I
1. built some NixOS Test driver on `x86_64` NixOS.
2. changed the permissions for /dev/kvm `chmod o-rw /dev/kvm`
3. ran `result/bin/nixos-run-vms`

Without this change that test failed right away with a log like this:
```
./nixos-run-vms
starting VDE switch for network 1
deleting VM state directory /tmp/vm-state-pia
if you want to keep the VM state, pass --keep-vm-state
deleting VM state directory /tmp/vm-state-satellite
if you want to keep the VM state, pass --keep-vm-state
deleting VM state directory /tmp/vm-state-sensor
if you want to keep the VM state, pass --keep-vm-state
running the VM test script
starting all VMs
pia: starting vm
pia # Formatting '/tmp/vm-state-pia/pia.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=536870912 lazy_refcounts=off refcount_bits=16
pia # Could not access KVM kernel module: Permission denied
pia # qemu-system-x86_64: failed to initialize kvm: Permission denied
pia: QEMU running (pid 2926214)
satellite: starting vm
satellite # Formatting '/tmp/vm-state-satellite/satellite.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=536870912 lazy_refcounts=off refcount_bits=16
satellite # Could not access KVM kernel module: Permission denied
satellite # qemu-system-x86_64: failed to initialize kvm: Permission denied
satellite: QEMU running (pid 2926260)
sensor: starting vm
sensor # Formatting '/tmp/vm-state-sensor/sensor.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=536870912 lazy_refcounts=off refcount_bits=16
sensor # Could not access KVM kernel module: Permission denied
sensor # qemu-system-x86_64: failed to initialize kvm: Permission denied
sensor: QEMU running (pid 2926271)
(1.33 seconds)
waiting for all VMs to finish
pia: waiting for the VM to power off
(0.00 seconds)
satellite: waiting for the VM to power off
(0.00 seconds)
sensor: waiting for the VM to power off
(0.00 seconds)
(0.00 seconds)
(1.33 seconds)
test script finished in 1.33s
cleaning up
(0.00 seconds)
```
while with the change the test proceeded without hardware acceleration via KVM.

I have also tested that this fixes the same issue when running QEMU inside the build sandbox as part of a NixOS Test. The NixOS Test checkbox is unchecked though, because there there is automatic NixOS Tests for the new behavior.

###### Motivation for this change

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125948
base-commit: 716815ce2a1fcb135843c7441648a59d62fb6eb6
