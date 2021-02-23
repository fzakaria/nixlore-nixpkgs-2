From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.tpm2-pytss: init at 0.2.4
Date: Tue, 23 Feb 2021 07:55:36 +0000
Message-ID: <114080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114080
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

tpm2-pytss is a python binding on tpm2-tss library

Unlike tpm2-tools, we cant provide a `LD_LIBRARY_PATH` at startup here. even editing the `os.environ['LD_LIBRARY_PATH']` does not work, it's only read at start up.
To overcome this limitation, I patched tpm2-tss itself, to ensure it would only `dlopen` from known path, like any other compiled package would do on nixos.
I think this also solve problems for people who would link against tpm2-tss itself, as I believe they currently would need to provide a `LD_LIBRARY_PATH` which I think is inconvenient.

cc @delroth I'd love if I could get your feedback on this.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114080
base-commit: 733a6f85641c064cf6f9d6aa16681325983caeb4
