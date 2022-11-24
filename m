From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Rename unifi-poller to unpoller
Date: Thu, 24 Nov 2022 17:21:58 +0000
Message-ID: <202708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202708
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Rename unifi-poller to unpoller to match upstream change.

Follow-up to #202563, in which @lukegb highlighted that the package name should be updated.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

NixOS tests executed:
```
$ nix-build ./prometheus-exporters.nix
...snip...
(finished: waiting for the VM to power off, in 1.13 seconds)
(finished: run the VM test script, in 10.15 seconds)
test script finished in 10.15s
cleanup
(finished: cleanup, in 0.00 seconds)
kill vlan (pid 7)
/nix/store/g180g9as5p9vblwm8x5a93dqabsn5d4l-vm-test-run-prometheus-unpoller-exporter
```
**Note**: Seem to be other unrelated broken tests in prometheus-exporters.nix... I disabled all other exporters in `exporterTests` to get this clean test run, otherwise I would have failures like:
```
nix-build ./prometheus-exporters.nix
error:
       Failed assertions:
       - Database dc=example has `olcDbDirectory` (/var/db/openldap) that is not a subdirectory of
       `/var/lib/openldap/`.
(use '--show-trace' to show detailed location information)
```
**Note**: This has a breaking change in the rename of the NixOS exporter module; eg. `services.prometheus.exporters.unifi-poller` has become `services.prometheus.exporters.unpoller`.  I wasn't sure how to resolve this breaking change given the abstraction in exporters.nix; I added it into the 23.05 release notes though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202708
base-commit: e4168845c752fdea46baf96e9c6f35fd590019f5
