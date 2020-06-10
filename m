From: "mtn" <mtn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tensorflow v2 fails to build
Date: Wed, 10 Jun 2020 07:06:52 +0000
Message-ID: <90025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90025
X-GitHub-Login: mtn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The derivation for tensorflow v2 fails to build on NixOS with a pip-related error

**To Reproduce**
Steps to reproduce the behavior:
1. Run the following [`shell.nix`](https://gist.github.com/mtn/5779479e946d3c25bdab348c609eba22)

**Expected behavior**
Tensorflow v2 builds cleanly

**Additional context**
The error:

```
these derivations will be built:
  /nix/store/4n8gn1mfcqs4c40pd3r8r4gvydd35ahx-python3.7-tensorflow-2.1.0.drv
building '/nix/store/4n8gn1mfcqs4c40pd3r8r4gvydd35ahx-python3.7-tensorflow-2.1.0.drv'...
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing wheel setup hook
Using wheelUnpackPhase
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
unpacking sources
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
patching sources
configuring
/build/dist /build
Unpacking to: unpacked/tensorflow_cpu-2.1.0...OK
Repacking wheel as ./tensorflow_cpu-2.1.0-cp37-cp37m-manylinux2010_x86_64.whl...OK
/build
no configure script, doing nothing
building
no Makefile, doing nothing
installing
Executing pipInstallPhase
/build/dist /build
Processing ./tensorflow_cpu-2.1.0-cp37-cp37m-manylinux2010_x86_64.whl
Requirement already satisfied: absl-py>=0.7.0 in /nix/store/8rdg5inblimnhqwx5ckj8mdmib6q2yvl-python3.7-absl-py-0.9.0/lib/python3.7/site-packages (from tensorflow-cpu==2.1.0) (0.9.0)
Requirement already satisfied: grpcio>=1.8.6 in /nix/store/wn47kbp8ni6xxaaqmzhyfms1vqhcvxbn-python3.7-grpcio-1.27.1/lib/python3.7/site-packages (from tensorflow-cpu==2.1.0) (1.27.1)
Requirement already satisfied: scipy==1.4.1; python_version >= "3" in /nix/store/hn9g90i0hc5xzp5fp74844q3jpf1zz88-python3.7-scipy-1.4.1/lib/python3.7/site-packages (from tensorflow-cpu==2.1.0) (1.4.1)
Requirement already satisfied: gast==0.3.2 in /nix/store/n9xqqbrr4arlgpi15gjjgbhl3zpasgl8-python3.7-gast-0.3.2/lib/python3.7/site-packages (from tensorflow-cpu==2.1.0) (0.3.2)
ERROR: Could not find a version that satisfies the requirement protobuf>=3.8.0 (from tensorflow-cpu==2.1.0) (from versions: none)
ERROR: No matching distribution found for protobuf>=3.8.0 (from tensorflow-cpu==2.1.0)
builder for '/nix/store/4n8gn1mfcqs4c40pd3r8r4gvydd35ahx-python3.7-tensorflow-2.1.0.drv' failed with exit code 1
error: build of '/nix/store/4n8gn1mfcqs4c40pd3r8r4gvydd35ahx-python3.7-tensorflow-2.1.0.drv' failed
```

**Notify maintainers**
@jyp @abbradar 

Sorry if this isn't a bug -- fairly new to using NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90025
