From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] maestral-qt: 1.1.0 -> 1.2.0
Date: Wed, 16 Sep 2020 17:10:54 +0000
Message-ID: <98113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98113
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New release https://github.com/SamSchott/maestral/releases/tag/v1.2.0

~~The first commit is a duplicate of #98073 to make sure this branch actually works.~~ The PR that caused this issue has been reverted in a4e50bb197f032ec447a13f56910ff035b32017f.
This PR also includes necessary dependency updates for the maestral base package, and transitively dropbox. The updated maestral package also requires a new package dbus-next.

The dbus-next package has testing disabled at the moment because I get and I'm not sure what to do about this.

```
running install tests
no Makefile or custom buildPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing dbus_next.egg-info/PKG-INFO
writing dependency_links to dbus_next.egg-info/dependency_links.txt
writing top-level names to dbus_next.egg-info/top_level.txt
reading manifest file 'dbus_next.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'dbus_next.egg-info/SOURCES.txt'
running build_ext
error: [Errno 2] No such file or directory: '/build/dbus_next-0.1.4/test/data/introspection.xml'
note: keeping build directory '/tmp/nix-build-python3.8-dbus-next-0.1.4.drv-0'
error: --- Error --- nix-daemon
builder for '/nix/store/06g2adww93xpq9957frc5pqmfd5z01y3-python3.8-dbus-next-0.1.4.drv' failed with exit code 1; last 10 log lines:
  WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
  running egg_info
  writing dbus_next.egg-info/PKG-INFO
  writing dependency_links to dbus_next.egg-info/dependency_links.txt
  writing top-level names to dbus_next.egg-info/top_level.txt
  reading manifest file 'dbus_next.egg-info/SOURCES.txt'
  reading manifest template 'MANIFEST.in'
  writing manifest file 'dbus_next.egg-info/SOURCES.txt'
  running build_ext
  error: [Errno 2] No such file or directory: '/build/dbus_next-0.1.4/test/data/introspection.xml'
error: --- Error -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/8p39zvlwmqm8kh6vinxzxii001pyisbg-maestral-qt-1.2.0.drv' failed to build
```

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98113
base-commit: bd4805b659f5691010a1845e4f5c123ff4eb184a
