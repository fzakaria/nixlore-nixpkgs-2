From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Sun, 23 Apr 2023 10:07:57 +0000
Message-ID: <227765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds [Darling](https://github.com/darlinghq/darling) which is a Darwin/macOS emulation layer for Linux.

Patches applied:

- https://github.com/darlinghq/darling/pull/1355: Fixes the incorrect assumption during ELF parsing in the wrapper generator
- https://github.com/darlinghq/darling/pull/1356: Makes pre-compiling Python 2 bytecode optional, at the cost of performance
- https://github.com/darlinghq/darling/pull/1358: Removes libsystem_m.dylib's reference to the store
- https://github.com/darlinghq/darling-nano/pull/1: Fixes incorrect sysconfdir for nano
- https://github.com/darlinghq/darlingserver/pull/10: Allows overriding the path to xdg-user-dir

Fixes #38628.

## Installing

Set `programs.darling.enable = true;` in your NixOS config. This will install the setuid wrapper necessary to start Darling. Then, run `darling shell`.

## Stuff To Try

See also https://docs.darlinghq.org/what-to-try.html
```console
$ uname -a
Darwin host 19.6.0 Darwin Kernel Version 19.6.0 x86_64

# You can also use a real copy of Xcode (I haven't tried)
$ xcode-select --install
[...]

# Compile some code
$ clang hello.c

# Install Nix (does not fully work yet - more below)
$ curl -LO "https://github.com/zhaofengli/nix-on-darling/releases/download/initial-hack/nixos-system-x86_64-darwin.tar.xz"
[...]
$ tar xpf nixos-system-x86_64-darwin.tar.xz -C /
[...]
$ bootstrap-nix
Bootstrapping Nix...
installing 'nix-2.13.3'
building '/nix/store/ja3kqp1qwz66iqbkg50wzj264rppcnmg-user-environment.drv'...
installing 'nss-cacert-3.86'
building '/nix/store/27fw1kpgngj3q29ndphb30dw1vkhaxdz-user-environment.drv'...
Run the following command to make Nix work in the current shell:
. '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'

$ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh

$ nix-instantiate --eval -E 'builtins.currentSystem'
"x86_64-darwin"

# Try other stuff
$ nix run nixpkgs#neofetch
                    c.'          zhaofeng@host 
                 ,xNMM.          -------------- 
               .OMMMMo           OS: macOS Catalina 10.15 Darling x86_64   
               lMM"              Kernel: 19.6.0 
     .;loddo:.  .olloddol;.      Uptime: 86 days, 4 hours, 9 mins 
   cKMMMMMMMMMMNWMMMMMMMMMM0:    Shell: fish /nix/store/jawzvjj5x2iwv8zmz0905ix2v62a9h3r-neofetch- 
 .KMMMMMMMMMMMMMMMMMMMMMMMWd.    DE: Aqua 
 XMMMMMMMMMMMMMMMMMMMMMMMX.      WM: Quartz Compositor 
;MMMMMMMMMMMMMMMMMMMMMMMM:       WM Theme: Blue (Print: Entry, AppleInterfaceStyle, Does Not Exist 
:MMMMMMMMMMMMMMMMMMMMMMMM:       Terminal: shellspawn 
.MMMMMMMMMMMMMMMMMMMMMMMMX.      Memory: 27141MiB / 32034MiB 
 kMMMMMMMMMMMMMMMMMMMMMMMMWd.
 'XMMMMMMMMMMMMMMMMMMMMMMMMMMk                           
  'XMMMMMMMMMMMMMMMMMMMMMMMMK.                           
    kMMMMMMMMMMMMMMMMMMMMMMd
     ;KMMMMMMMWXXWMMMMMMMk.
       "cooc*"    "*coo'"
```
## Nix

The official Nix install script does not work on Darling due to its attempts to modify partitions and users on the system. Nix also has trouble [clearing file attributes](https://github.com/NixOS/nix/blob/7474a90db69813d051ab1bef35c7d0ab958d9ccd/src/libstore/local-store.cc#L607-L615) in the emulated filesystem.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227765
base-commit: 1c246cb33f142a349be7218c1c86be526b9b1b17
