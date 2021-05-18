From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nsd: make nsd-checkconf work when configuration contains keys (#118140)
Date: Tue, 18 May 2021 23:08:55 +0000
Message-ID: <123598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123598
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[see #118140]
When `services.nsd.keys` is used, the `nsd-checkconf` fails because the included files are not present at build time.
This patch replaces the `include: ` directives with mock keys with the appropriate algorithm. After the `nsd-checkconf` succeeds, the original file is restored.
I chose to use `tsig-keygen` to generate keys that have the same algorithm as the original ones. Its `-r` option was deprecated (so we can't -r `/dev/zero` to sidestep the RNG). However, as the generated keys don't remain in `$out`, the build should still be repeatable. I'm open for suggestions on this though.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123598
base-commit: a4a35cdb0de5b278499df95fe827903ebf707a64
