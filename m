From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] skytemple: init at 1.2.3
Date: Sun, 30 May 2021 16:18:31 +0000
Message-ID: <124977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124977
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Mostly, the fact that running the program without packaging it is awkward. I tried using `pip install --upgrade skytemple[eventserver,discord]` as mentioned in program's readme, but that doesn't work all that well on NixOS.

Two of the packages have a custom `patchPhase` because the build scripts try to clone a git repository which is obviously disallowed, however this can be avoided by cloning the repository in advance. I'm using an unstable version for `skytemple-rust` as it contains various improvements to the build process, in particular it includes `Cargo.lock` file.

I think @marius851000 may be interested in maintaining this package, if they are fine with that I can add them to maintainer list.

If preferred, I could split this into multiple commits, it's just a single commit because it's more convenient to develop this way, but once it's code reviewed I'm fine with splitting this into multiple parts.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)

  `skytemple-ssb-debugger` crashes when executed directly, and I have no idea whether that's intended or not. However, when the debugger is executed from `skytemple` executable it works correctly. I'm assuming this program wasn't intended to be called directly.
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124977
base-commit: 0882e24b7148e54eca9722c39021590bff47c8c0
