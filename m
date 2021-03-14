From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tensorflow-bin_2 fails on Mac OS
Date: Sun, 14 Mar 2021 23:29:17 +0000
Message-ID: <116364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116364
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Tensorflow binary builds don't work on mac os. (neither do the source build, but that's a separate issue)

**To Reproduce**
```
$ nix-build '<nixpkgs>' --show-trace -A python37Packages.tensorflow-bin_2                                                                                                     
this derivation will be built:
  /nix/store/cc5p6r864smaf5mm8bqb9dbp6d7jkb3x-python3.7-tensorflow-2.1.0.drv
building '/nix/store/cc5p6r864smaf5mm8bqb9dbp6d7jkb3x-python3.7-tensorflow-2.1.0.drv'...
Sourcing python-recompile-bytecode-hook.sh
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing wheel setup hook
Using wheelUnpackPhase
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
patching sources
configuring
/private/tmp/nix-build-python3.7-tensorflow-2.1.0.drv-0/dist /private/tmp/nix-build-python3.7-tensorflow-2.1.0.drv-0
Unpacking to: unpacked/tensorflow-2.1.0...OK
substitute(): ERROR: file '--replace' does not exist
error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
builder for '/nix/store/cc5p6r864smaf5mm8bqb9dbp6d7jkb3x-python3.7-tensorflow-2.1.0.drv' failed with exit code 1
```
**Expected behavior**

Tensorflow installs on my mac.

**Additional context**

See https://discourse.nixos.org/t/tensorflow-on-20-09-mac/11931/2.

**Notify maintainers**

@jyp @abbradar

**Metadata**
```
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(noah): `"nixpkgs-20.09.3072.d4c29df154d, home-manager-20.09"`
 - nixpkgs: `/Users/noah/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116364
