From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trivial-builders: refactor writeTextFile to be overridable, fixes #126344
Date: Sun, 13 Jun 2021 15:03:18 +0000
Message-ID: <126758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126758
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: For anyone that looks at this after it's merged, the most up to date and detailed information will be in the commit message.

###### Motivation for this change
This fixes #126344, specifically with the goal of enabling overriding the
checkPhase argument.

This allows among other things, enabling bash extension for the checkPhase.
Previously using such bash extensions was prohibited by the writeShellScript
code because there was no way to enable the extension in the checker.

Here is an example of what is now possible:

```nix
(writeShellScript "foo" ''
  shopt -s extglob
  echo @(foo|bar)
  '').override (old: {
    checkPhase = ''
      export BASHOPTS
      shopt -s extglob
      ${old.checkPhase}
      #shopt -u extglob\n
      '';
    })
```

###### Things done
I tested if the example expression above evals.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126758
base-commit: c9cc001679617321b64641cbfcf969fc749a8295
