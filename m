From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_rippled-validator-keys-tool:_20180927-d7774bc_?= =?utf-8?q?=E2=86=92_0.3.2?=
Date: Sun, 14 Feb 2021 16:38:41 +0000
Message-ID: <113127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113127
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix build that's been broken on hydra since 2019 (https://hydra.nixos.org/build/136814227). Prior failure was noted here: https://github.com/NixOS/nixpkgs/pull/112951#issuecomment-778687799

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
[mcgibbon@pn50:~/projects/nixpkgs]$  result/bin/validator-keys 
validator-keys [options] <command> [<argument> ...]
General Options:
  -h [ --help ]         Display this message.
  --keyfile arg         Specify the key file.
  -u [ --unittest ]     Perform unit tests.
  --version             Display the build version.

Commands: 
     create_keys                   Generate validator keys.
     create_token                  Generate validator token.
     revoke_keys                   Revoke validator keys.
     sign <data>                   Sign string with validator key.
     show_manifest [hex|base64]    Displays the last generated manifest
     set_domain <domain>           Associate a domain with the validator key.
     clear_domain                  Disassociate a domain from a validator key.
     attest_domain                 Produce the attestation string for a domain.

[mcgibbon@pn50:~/projects/nixpkgs]$  result/bin/validator-keys  --version
validator-keys version 0.3.2
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113127
base-commit: a09b4440e976fd1190d7946ffd573cbba545ff8c
