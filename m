From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/25] ocamlPackages: cohttp: 2.5.0 -> 4.0.0; conduit: 2.2.2 -> 4.0.0
Date: Wed, 31 Mar 2021 13:59:45 +0000
Message-ID: <118144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118144
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this currently breaks pretty much all `git` and `irmin` packages. They plan to move away from cohttp sometime soon after which this shouldn't be an issue anymore: <https://github.com/mirage/ocaml-git/pull/457#issuecomment-811086531>

I'm marking this as a draft until more stuff develops. I would be fine with marking the affected `irmin`/`git` packages as broken until new releases happen, but there is also probably no real urgency.

At the very least it would be nice to wait for <https://github.com/mirage/ca-certs/issues/16> being resolved which breaks a few test suites for us with the new certificate validation in `conduit-lwt-unix`.

The mirage update could theoretically be merged now, but it may resolve dependencies on cohttp / conduit wrong relative to the state of `ocamlPackages` (haven't checked).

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118144
base-commit: 4397711c75f675f9f41cd18256362240c7ba2774
