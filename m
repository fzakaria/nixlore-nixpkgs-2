From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rpm2targz: init at 2021.03.16
Date: Mon, 15 Mar 2021 20:30:21 +0000
Message-ID: <116469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116469
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR packages rpm2targz (with patches from [Gentoo](https://github.com/gentoo/gentoo/blob/master/app-arch/rpm2targz/rpm2targz-9.0.0.5g-r2.ebuild), which are afaik the most recent ones).

Description from Slackware:
>  Converts an RPM (RedHat Package Manager) to a Slackware-compatible [.tar.gz] package. In case you ever run across the need to obtain something that is only in RPM format, this program may come in handy.

The package consists of a shell script `rpm2targz` and a C program `rpmoffset`, plus a bunch of symlinks to the shell script.
It has a Makefile, but it is probably easier to just copy the necessary instructions from the Makefile into `buildPhase`.
The shell scripts requires `coreutils, cpio, tar, zstd`

Repology entry: https://repology.org/project/rpm2targz/packages

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - new package, no dependees, ~41,5 MiB.
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116469
base-commit: f295110b26195185e5d43a46bd87e639722cfba7
