From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsoup: support cross by disabling gobject-introspection and vala
Date: Tue, 18 May 2021 17:17:36 +0000
Message-ID: <123549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123549
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this is a mass rebuild since the introspection flag is added :(.

###### Motivation for this change

Make more cross compilation possible. This is one of multiple patches to disable introspection. We lose some features when doing that, but at least we can make cross-compilation possible for the packages that have introspection disabled.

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

I only built this on master, not (yet) on staging. Should now build both as native and at least for aarch64-multiplatform. I will start a build for both (at least for cross, the other shouldn't be different) on staging, but that'll take a while.

I've also applied nixpkgs-fmt on this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123549
base-commit: 17689c66d46a2a1ff20ed3b1b83f8ac83aedf0bc
