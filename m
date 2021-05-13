From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fakeroot: fix Darwin by applying an additional patch from Brew
Date: Thu, 13 May 2021 13:47:47 +0000
Message-ID: <122832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122832
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing cross-building of Linux Docker images on macOS hosts. It almost works except for a runtime linker error with `libfakeroot`. The reason is that the patchset ported over from Brew is currently incomplete. One additional patch is missing, but it needs to be applied to a generated file, so an intermediate `make` as to run first.

I ported the change from the [`fakeroot` Brew formula](https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/fakeroot.rb#L52-L76). The patch [is explained upstream](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=766649#20).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122832
base-commit: 5687a345be5806c3ba6fc3ca33b38525f28c905a
