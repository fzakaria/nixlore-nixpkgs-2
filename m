From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] build-rust-package: by default set well known environment variables to build with system libraries
Date: Wed, 14 Jun 2023 23:33:30 +0000
Message-ID: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Verified with

changed packages in this PR:
```
nix build .#polkadot .#felix-fm .#faircamp .#watchmate .#wezterm .#wasm-pack .#deno .#lldap .#meilisearch .#windmill .#ukmm .#temor-rs .#rye .#namaka .#railway .#cargo-semver-checks .#sentry-cli .#squawk .#wrangler_1 .#krill .#rustus .#qdrant .#materialize .#teleport .#garage .#boxxy .#broot .#codemov .#codevis .#fw .#rust-motd .#vector .#websocat .#cjdns .#finddomain .#ratman .#termscp .#xh .#eroxbuster .#noseyparker .#mdbook-linkcheck .#termbook .#nearcore .#snarkos .#solana-cli .#solana-validator .#lapce .#artem .#tickrs .#zola .#habitat .#elan .#delta .#git-dive .#git-trim .#gitoxide .#gitui .#jujutsu .#dmlive .#cloud-hypervisor .#scryer-prolog .#moon .#prisma-engines
```
packages containing libsodium-sys:
```
NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_NONSOURCE=1 nix build --impure .#cjdns .#habitat .#rustdesk .#gst_all_1.gst-plugins-rs .#scryer-prolog
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237849
base-commit: 95c729c030b3011c5c89107ac9fa30f7249135fe
