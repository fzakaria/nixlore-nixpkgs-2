From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/83] treewide: drop no-op `doInstallCheck` from python packages
Date: Sun, 13 Dec 2026 17:29:29 +0000
Message-ID: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213172929.bGVOfiVrAeImS29YCCkpkQ7KqGIYvhREcEqhMTQWn6w@z>

In collaboration with @GrimmTheShrimp (thanks a lot!! :D ), I've managed to find a bunch of packages which explicitly set `doInstallCheck`, which is [ignored by `mk-python-derivation.nix`](https://github.com/nixos/nixpkgs/blob/22e3ae0df8a2bac2ba6dee537656c7266b4b08cd/pkgs/development/interpreters/python/mk-python-derivation.nix#L406-L408).
Python builders instead derive `doInstallCheck` from `doCheck`, and default to `true` if `doCheck` is not set:
```nix
# Python packages don't have a checkPhase, only an installCheckPhase
doCheck = false;
doInstallCheck = attrs.doCheck or true;
```
This PR drops all of the occurrences of `doInstallCheck` for Python builders since they're no-ops and drops the `doCheck = false` for packages where an `installCheckPhase` is supposed to run.

Now, this PR also has a _few_ behavioral differences:
1. `erosmb`: enables the custom `installCheckPhase`.
2. `kerbrute`: drop the custom `installCheckPhase`, since it's failing and there's no way to fix it.
3. `pyscan`: enables `versionCheckHook`.
4. `safeeyes`: enables `versionCheckHook`.

You can check the list of packages yourself using Grimmauld's script:
```sh
nix-eval-jobs --workers 5 --apply '
  pkg:
    if pkg ? overridePythonAttrs then
      let
        result = pkg.overridePythonAttrs (old: {
          passthru = (old.passthru or {}) // {
            originalInstallCheck = old.doInstallCheck or null;
          };
        });
      in
        {
          originalInstallCheck = result.passthru.originalInstallCheck or null;
        }
    else
      {}
' '<nixpkgs>' 2> /dev/null | jq -r '
  select(.extraValue.originalInstallCheck != null) | .attr
'
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601939
base-commit: cfe82a9cf1942ce7be75495cfce22689893fdd54
