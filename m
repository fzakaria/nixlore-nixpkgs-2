From: "gerolf-vent" <gerolf-vent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Resolved conflict of reserved delimiter ':' in device names when booting
Date: Wed, 08 Mar 2023 12:49:42 +0000
Message-ID: <220147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220147
X-GitHub-Login: gerolf-vent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

bcachefs uses `:` in device paths to separate multiple devices, but it might occur in valid device paths too. If for example a device path in `/dev/disk/by-id` is used that contains a `:`, the stage-1 init script will split that path and wait for two devices that will never exist. This additional check for bcachefs tests, whether the splitted paths are absolute and in `/dev`, which very likely would not happen with normal device paths.

Here an example for a configuration that NixOS can't boot without the fix, but is desireable, because of the unique device path:
```nix
{...}:
{
  fileSystems."/" = {
    device = "/dev/disk/by-id/md-uuid-87f8d026:9d4e4aa1:b8ac6c73:7cf43cb2";
    fsType = "ext4";
  };
}
```
I've tested the change with the following code snipped that emulates the `waitDevice` function:
```sh
test() {
    local device="$1"
    local IFS=:
    for dev in $device; do
        if ! [ "${dev:0:5}" = "/dev/" ]; then
            IFS=
        fi
    done
    for dev in $device; do
        echo "$dev"
    done
}

echo ":: Test 1"
test "/dev/disk/by-id/md-uuid-87f8d026:9d4e4aa1:b8ac6c73:7cf43cb2"
echo ":: Test 2"
test "/dev/sda:/dev/sdb:/dev/sdc"
```
which outputs
```
:: Test 1
/dev/disk/by-id/md-uuid-87f8d026:9d4e4aa1:b8ac6c73:7cf43cb2
:: Test 2
/dev/sda
/dev/sdb
/dev/sdc
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220147
base-commit: 2ea5e5d0e0e6f8566a576418bff813de69ca0be5
