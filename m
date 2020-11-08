From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Sun, 08 Nov 2020 14:20:28 +0000
Message-ID: <103138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

See #62820.

This PR provides:

- A `pleroma-otp` package, the official pleroma binary distribution.
- A pleroma NixOS module.
- A NixOS manual entry explaining how to setup this module.
- A NixOS VM test testing that module. (`nix-build -A nixosTests.pleroma` to run it).

Some random notes:

- Using a binary distribution is far from ideal, however, building this Elixir project turned out being quite complex. `pleroma-otp` is just a starting point, it'd be nice to compile the project from scratch ourselves in the future.
- The VM test required to patch the `toot` CLI. I'll try to upstream that patch. (Edit: https://github.com/ihabunek/toot/pull/180)
- My English spelling is generally pretty bad, please be as pedantic as you can while reviewing the pleroma manual entry.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103138
base-commit: 4bd7e2503446886fa7af12514ebf77ca5817a727
