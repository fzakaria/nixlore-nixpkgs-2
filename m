From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/postgresql, nixos/molly-brown, nixos/nginx: fix description and comment
Date: Fri, 12 Feb 2021 08:25:10 +0000
Message-ID: <112869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112869
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Documentation cosmetics.

###### Things done
* nixos/postgresql: fix description of ensureUsers.ensurePermissions

    `attrName` and `attrValue` are now in correct order.

* nixos/molly-brown: fix description of certPath
    `allowKeysForGroup` is no longer available so this drops

    ```
    security.acme.certs."example.com".allowKeysForGroup = true;
    ```
    line. `SupplementaryGroups` should be enough for
    allowing access to certificates.

* nixos/nginx: fix comment about acme postRun not running as root

    As of 67a5d66 this is no longer true, since acme postRun runs as root.
    The idea of the service is good so reword a comment a bit.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112869
base-commit: edf3a8376e51458cb44fa282a372fec9517761c3
