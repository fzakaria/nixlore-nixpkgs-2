From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Pop, object system with multiple-inheritance for nix
Date: Sun, 14 Mar 2021 02:57:12 +0000
Message-ID: <116275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116275
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new experimental library: POP, a prototype object system with multiple inheritance.

I use POP a lot to customize the Gerbil packages, as defined in
https://github.com/NixOS/nixpkgs/pull/114449

###### Motivation for this change

I needed a prototype object system to customize my configurations. As compared to the many unassuming object systems already in Nix, I tweaked the API so the types are slightly simpler, then I added multiple inheritance to it because it enabled more modular configurations.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116275
base-commit: e5dc9f101c8631fb8d9bd5c7e4d0f6e17c33bcd8
