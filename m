From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dendrite: remove
Date: Thu, 20 May 2021 01:24:03 +0000
Message-ID: <123753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123753
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are some usability problems around the module re: dynamic user's ability to access protected files (you currently need to copy these into the persistent state directory). I said I'd fix it before the 21.05 branch off, but I could not due to some issues I ran into with systemd.

@dotlambda I'm not going to be able to get LoadCredential working before systemd 248 likely. There are other workarounds to improve the ergonomics of DynamicUser with the TLS/federation keys but not sure if we could get those in before 21.05. I can make a PR un-reverting this which includes the tests/etc.

###### Things done
Remove dendrite, dendrite module, dendrite tests.


- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123753
base-commit: f3bacf60ccca4b8fe47ca8d3efb76d2908275b52
