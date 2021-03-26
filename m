From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/buildkite-agents: Allow agent concurrency
Date: Fri, 26 Mar 2021 18:03:16 +0000
Message-ID: <117714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117714
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a fairly naive implementation of what upstream recommends: https://buildkite.com/docs/tutorials/parallel-builds#running-multiple-agents

The basic idea is that you can set `count` to a number for any agent configuration, and you get multiple units with the same config.

Also added `extraServiceConfig` to get merged into each unit, so make it easier to set things like EnvironmentFile, which we use for things like tokens.

###### Things done

* Added option `services.buildkite-agents.<name>.count`
* Added option `services.buildkite-agents.<name>.extraServiceConfig`
* Added tests for new options

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117714
base-commit: 109d6b3bdbac150c23ac134682c591c679e20a5b
