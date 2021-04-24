From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Fix make disk image automatic size
Date: Sat, 24 Apr 2021 03:28:42 +0000
Message-ID: <120489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

 - #89331
 - #107212
 - #120481

This is doing the actual accounting we need to do to make the partition big enough to fit data.

This was tested by setting `additionalSpace` to `0`. Any other values (like the default 512MiB) can hide subtle issues. But the default 512MiB is fine, since it also hardens this implementation from small deviations.

The accounting fixes here comes from work I did for Mobile NixOS.

 - https://github.com/NixOS/mobile-nixos/tree/master/lib/image-builder

See also:

 - https://github.com/NixOS/nixpkgs/blob/93de027ee045d0c1fbf13418fb86d86e6309b962/nixos/lib/make-ext4-fs.nix#L58-L63

Don't forget to read the commit messages!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120489
base-commit: 0ca4f6b7395ffcfd0153791f9623a4844650b023
