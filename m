From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fmt: Open enableShared option
Date: Tue, 14 Jul 2020 10:15:19 +0000
Message-ID: <93101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93101
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some application (e.g. gerbera) requires the possibility to compile fmt as external.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS,
   - [ ] macOS
   - [x] other: debian with nix
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] impact on package closure size: No change [1]
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

----

[1] with the following command:
```
% nix-build --expr "(import <nixpkgs> {}).callPackage ./pkgs/development/libraries/fmt {
  enableShared = (true|false); }"
```
before:
/nix/store/gijq38rh428pcy7xivbwpwafqv2al4bw-fmt-6.2.1              39607656

after:
/nix/store/bnzn9f2dgdgigad2snahr9fk6x97if21-fmt-6.2.1              39607656

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93101
base-commit: 5443325ce6b8a22986120d521caee499a7abc0a0
