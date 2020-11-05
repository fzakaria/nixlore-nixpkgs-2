From: "cruegge" <cruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage-1: create /dev/std{in,out,err} symlinks
Date: Thu, 05 Nov 2020 15:21:47 +0000
Message-ID: <102938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102938
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

One of my activation scripts broke during boot after updating to 20.09, the error message saying that `/dev/stdin` is missing. It turns out that a recent change to udev (systemd/systemd@6b2229c) removes generation of the `/dev/std{in,out,err}` symlinks. They are still created by systemd at the end of stage-2, but are missing during the first run of the activation scripts. This PR adds them in stage-1, around the place where udevd is started and the `/dev/fd` symlink is created.

The other option would have been to revert 16bdaf3 and resurrect the `stdio` block in the activation scripts. However, since that block has been obsolete for a while, there may now be activation script snippets around that need `/dev/stdin` but do not declare a depencency on `stdio`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102938
base-commit: eeb8ffabbd2ab80ae223156a364e6db10b7ebee9
