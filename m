From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] google-compute-engine: fix incorrect usage of buildPythonApplication
Date: Mon, 05 Apr 2021 10:59:06 +0000
Message-ID: <118585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118585
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `google-compute-engine` package is currently built
with `buildPythonApplication`, which prevents the output of any Python modules
that result from building `google-compute-engine`.

This is almost always fine, except in the case of running certain utilities
from a GCE instance, e.g., `gsutil`.

While the `google-cloud-sdk` package *does* support including `google-compute-engine`
in the Python environment it uses to run the `gsutil` executable, since `google-compute-engine`
is built with `buildPythonApplication`, its Python modules are never installed into that
environment and thus `gsutil` fails when trying to run on a GCE instance.

This PR address the problem by switching `google-compute-engine` over to
`buildPythonPackage`, and since the `all-packages.nix` expression is already
using `toPythonApplication` the existing conventions are followed as per this
documentation
(https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/118585
base-commit: fae6b041601b9fa0e42e799736c212748cba9d6e
