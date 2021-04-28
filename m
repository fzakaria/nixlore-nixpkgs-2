From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Wed, 28 Apr 2021 21:18:46 +0000
Message-ID: <121083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

gnupg-2.3 changes how gnupg handles smartcards, and some fallback behavior. I'm suspicious it's might affect NixOS GPG users, so I'm sending this in so that we can make it easy for folks to **optionally** try out gpg-2.3.

Note that this change will not affect any current NixOS users. It does not change the gpg that (virtually all) system components are built with.

It is expected that users using this, are using Home-Manager and the options I've recently added for managing the package used for both gpg-agent and gpg.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
g

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121083
base-commit: 7b90eb5d8f33ab266b3384894fefe0d0dcda1c18
