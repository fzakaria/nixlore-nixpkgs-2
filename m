From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 30 Nov 2020 09:51:54 +0000
Message-ID: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `rules_scala` for Bazel has added [support for Scala 2.13](bazelbuild/rules_scala#809) lately. According to their [compatibility matrix](https://github.com/bazelbuild/rules_scala#bazel-compatible-versions) it requires at least Bazel 3.5.

Upgrading bazel in nixpkgs is blocked currently on dm-sonnet, since it needs the `--incompatible_disable_deprecated_attr_params=false` being passed to bazel, which has been removed in bazel 3.4.0 (https://github.com/bazelbuild/bazel/commit/1ed9a072c93409d92f838f3ae3056602e7e59515).

Currently, in order to build dm-sonnet, which depends on tensorflow 1, which in turn requires bazel 0.26, you have to build bazel 0.26 and bazel 3. The same is true for tensorflow-probability.

Using the same old bazel version to build dm-sonnet and tensorflow-probability which is a hard requirement for tensorflow 1 unblocks the situation for bazel 3.

Note that building dm-sonnet and tensorflow-probability is impossible since tensorflow 1 is broken right now: #104801

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` (bazel-remote, bazel-watcher, gvisor build successfully -- I ran out of disk space when building tensorflow 2)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105439
base-commit: 2f79819ce2581ffaddf6ce1c468113805f3ac86c
