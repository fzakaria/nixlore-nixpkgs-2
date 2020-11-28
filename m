From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vdirsyncer: disable flaky test
Date: Sat, 28 Nov 2020 19:17:34 +0000
Message-ID: <105277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105277
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Since #103073 the hydra build of vdirsyncer was broken.

Disables sync_test:test_create_collection, a flaky test which exceeds its
deadline and breaks the build on hydra, e.g [this hydra build log](https://hydra.nixos.org/build/130683519/nixlog/1)

Upstream vdirsyncer issue: https://github.com/pimutils/vdirsyncer/issues/837

Since things seem to work for most people, my guess is that it works on beefier machines than my laptop or the hydra builder. I don't know if there is some way to increase the test timeout easily or if this is actually some performance regression.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev fixVdirsyncerTest"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105277
base-commit: 336628268fd8306e5015bf8c5e8d4ef10f43625a
