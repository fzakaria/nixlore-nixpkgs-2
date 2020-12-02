From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Wed, 02 Dec 2020 09:31:51 +0000
Message-ID: <105674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds a package for the `radicle-upstream` p2p code collaboration client ([homepage](https://radicle.xyz/)).

Some notes:

- This is an electron app bundled as an appimage. I just downloaded the appimage directly from the releases site. My understanding is that the infra for from source builds of electron apps doesn't really exist in nixpkgs atm, so this is an acceptable practice. Happy to put together a from source build if there are some nice examples I can copy.

- The package here is a little dirty because `radicle-upstream` drops a git helper `git-remote-rad` into the users home directory. This is a dynamically linked binary, so I needed to open up the appimage and `patchelf` it before bulding the final wrapped appimage. In the future it might make sense to add a seperate package for the `git-remote-rad` helper and allow interaction with the radicle network without the UI. I kept them together for now as it allows the simplest installation experience (a single package), and the git helper can't publish to the network without the UI running at the moment anyway, so it's currently not very useful by itself.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105674
base-commit: 1b35b3d3a776e20e4595c47f2f97158c6d360309
