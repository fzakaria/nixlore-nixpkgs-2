From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/initrd-network: run udhcpc in the background
Date: Mon, 06 Mar 2023 08:30:35 +0000
Message-ID: <219805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219805
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

initrd networking is often used to provide encryption keys to non-interactive computers. These computers are likely to be in a data-center style environment where direct access is difficult. If dhcp fails for any reason, this can mean a call out to recover the computer.

To tolerate transient failures, keep the dhcp client running in the background.

###### Description of changes

The main change is to replace `--quit --now` with `--background`, the [README](https://udhcp.busybox.net/README.udhcpc) describes the options as follows:
```
-b, --background                Fork to background if lease cannot be
                                immediately negotiated.
-n, --now                       Exit with failure if lease cannot be
                                immediately negotiated.
-q, --quit                      Quit after obtaining lease
```
The motivation is to be a more standard dhcp client daemon, and mitigate potential problems like booting up before the dhcp server on power failure, or sitting at the boot prompt long enough to require renewing the lease. A long running daemon may have to handle a change to the address, so I ported over `deconfig`. This also removes the need for the explicit link up step, since udhcpc calls `deconfig` on initialize.
```
	deconfig: This argument is used when udhcpc starts, and
	when a leases is lost. The script should put the interface in an
	up, but deconfigured state, ie: ifconfig $interface 0.0.0.0.
```
Now that there's a process running in the background, we have to clean it up as part of boot, so we use the pid file feature. udhcpc cleans up the pid file by itself on exit.

As far as I can tell, stopping the udhcpc daemon does not release the addresses, so it should behave as before with respect to the `flushBeforeStage2` option.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219805
base-commit: 8687b719c14681b88f6d5f0ea72b78959fc43423
