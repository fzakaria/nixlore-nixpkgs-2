From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] miniupnpd: use iptables-legacy
Date: Sat, 18 Mar 2023 11:13:38 +0000
Message-ID: <221831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221831
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

As noted in https://github.com/NixOS/nixpkgs/pull/80984#issuecomment-1189280812 , UPnP-related tests have been failing since we switched to iptables-nft in 21.11. This seems to happen because in practice miniupnpd ends up using iptables-nft for initial setup scripts, but it uses iptables (-legacy) directly from the C code. As such, it is unable to find the chains it needs at runtime.

This PR makes it always use iptables-legacy. I am aware this is a less-than-ideal solution (users will end up having rules in both iptables-nft and iptables-legacy, which can be confusing). However, this is a straightforward fix that at least makes the module functional for now.

As misuzu has noted in https://github.com/NixOS/nixpkgs/pull/80984#issuecomment-1189342730 , we could in theory use miniupnpd nftables backend with the NixOS iptables-nft firewall. In practice, I have not been able to successfully implement this as of now. For one, iptables-based NixOS firewall sets up separate `ip` and `ip6` chains, while miniupnpd's nftables backend seems to assume an `inet` chain (which would be true in a pure-nftables firewall) and so fails to update the rules.

I am interested in eventually putting in some work to support the proper nftables backend in this module (when `networking.nftables.enabled = true;`). I would say that at least https://github.com/NixOS/nixpkgs/pull/207758 is a prerequisite for that.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221831
base-commit: 2e29c38ec41236bef9a4ae8001beb47bc215d99c
