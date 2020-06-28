From: "cartesian-theatrics" <cartesian-theatrics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Python fbprophet
Date: Sun, 28 Jun 2020 02:17:41 +0000
Message-ID: <91701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701
X-GitHub-Login: cartesian-theatrics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I'm trying to add a python library called fbprophet. I'm just starting with Nix and ran into an issue building the `stanpy` dependency:

```
======================================================================
ERROR: test_cross_validation (fbprophet.tests.test_diagnostics.TestDiagnostics)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/fbprophet-0.6/fbprophet/tests/test_diagnostics.py", line 35, in test_cross_validation
    m = Prophet()
  File "/build/fbprophet-0.6/fbprophet/forecaster.py", line 141, in __init__
    self._load_stan_backend(stan_backend)
  File "/build/fbprophet-0.6/fbprophet/forecaster.py", line 154, in _load_stan_backend
    logger.debug("Loaded stan backend: %s", self.stan_backend.get_type())
AttributeError: 'Prophet' object has no attribute 'stan_backend'
```
There's some discussion of the problem here:
https://github.com/facebook/prophet/issues/1462

Any help would be much appreciated!

###### Motivation for this change
Add fbprophet python library.

###### Things done
This is not quite building yet.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91701
base-commit: db5bbef31fa05b9634fa6ea9a5afbea463da88ea
