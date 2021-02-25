From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Expose kernel version in toplevel
Date: Thu, 25 Feb 2021 12:06:14 +0000
Message-ID: <114351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114351
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This came up in https://github.com/NixOS/nixpkgs/pull/105910.
Currently in several places code extracts the kernel version from the kernel symlink in toplevel. This pr instead exposes it directly in a file "kernel-version" in toplevel.
This allows to use the actual kernel version (for example with `rc` suffix) rather than the name of the subdirectory of `lib/modules`.
Also said directory may not exist (e.g. if the kernel is compiled without modules), so the old way introduced some complexity which exposing the version this way avoids.
The boot loader code will still want to support old generations for some time, so it has to fall back to the old behavior.
I adjusted `systemd-boot`, but my perl is not fluid enough, so I didn't touch the `install-grub` script; help is appreciated here.
Also `install-grub` appears to conflate the nixos version and the kernel version somehow?

This is WIP, because I first want to get some feedback, if that is a good approach at all.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114351
base-commit: ddf6d28756cf4e834fcbed2e38a3b032554c59d9
