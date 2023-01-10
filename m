From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/swap: add device dependencies
Date: Tue, 10 Jan 2023 00:46:41 +0000
Message-ID: <209977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209977
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Work in progress

- `nixosTests.misc` is broken because it uses a swap file rather than a device.

###### Description of changes

The `mkswap-<device>` service can fail if the underlying swap device isn't ready by the time the service runs. I found this happening on a NAS where swap was configured on an mdraid mirror. The mirror would eventually come up, but not before the swap service had run and already failed.

The service doesn't have any dependency on the underlying device itself, but it does have this:
```
unitConfig.RequiresMountsFor = [ "${dirOf sw.device}" ];
```
For example, if your swap device is `/dev/disk/by-id/some-device`, then the unit will have `RequiresMountsFor=/dev/disk/by-id`. The [documentation for `RequiresMountsFor`](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#RequiresMountsFor=) reads (emphasis mine):

> Takes a space-separated list of absolute paths. Automatically adds dependencies of type Requires= and After= for **all mount units required to access the specified path**.

Which mount units are required to access the path `/dev/disk/by-id`, or `/dev` for that matter? Certainly not your swap partition. So, we remove the `RequiresMountsFor` line. (For what it's worth, this was added a decade ago and not tweaked since then.)

We then add the swap device unit to `Requires` and `After`. This ensures that the specific device node used for swap is available before the script runs.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] armv7l-linux (cross)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    - [x] `swap-partition`
    - [ ] `misc` (**BROKEN**)
    - [x] `hibernate`
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209977
base-commit: 98a1ee979e88ade19bb4f0428a6176b139e75af4
