From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oneDNN: use SSE 4.1 when running tests
Date: Thu, 23 Jul 2020 07:11:40 +0000
Message-ID: <93692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93692
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build of oneDNN failed in Hydra, with illegal instructions while running tests:

https://hydra.nixos.org/build/124285930/nixlog/1

Since tests do pass on my machine, ofborg, and I think @marsam 's machine (update to 1.5.1), I think feature detection fails on the Hydra builder? (Most likely depending on the builder?)

This change caps tests at SSE 4.1, which is supported on many Intel/AMD CPUs since 2006/2007. If tests pass with SSE 4.1, oneDNN is most likely correctly built and this makes the build more resistant against feature detection problems on builders.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93692
base-commit: 4e0f91170f11e2fd331e19fc6092975c558a3177
