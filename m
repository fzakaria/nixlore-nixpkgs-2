From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libnvidia-container: 1.5.0 -> 1.9.0
Date: Tue, 10 May 2022 13:17:38 +0000
Message-ID: <172336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172336
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR bumps `libnvidia-container` from 1.5.0 to 1.9.0.

This bump includes the changes from 1.8.0, which allow support for cgroupv2 when building go-based NVC.

I've tested this change on my desktop which has an NVIDIA GeForce RTX 2080 SUPER GPU with both docker and podman:

## Tests

### list GPUs

#### docker
```
$ docker run --runtime nvidia --rm nvidia/cuda:11.6.1-base-ubi7 nvidia-smi --list-gpus
GPU 0: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-16efc9cd-6886-5c12-52f8-2bef887747d9)
```
#### podman
```
$ podman run --runtime nvidia --rm nvidia/cuda:11.6.1-base-ubi7 nvidia-smi --list-gpus
GPU 0: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-16efc9cd-6886-5c12-52f8-2bef887747d9)
```
### list GPUs from tensorflow

#### docker
```
$ docker run -e TF_CPP_MIN_LOG_LEVEL=1 -e LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu --runtime nvidia --rm tensorflow/tensorflow:2.8.0-gpu python -c 'import tensorflow as tf

devices = tf.config.list_physical_devices("GPU")
assert devices, "no GPU devices found"

print("\n".join(map(repr, devices)))
'
PhysicalDevice(name='/physical_device:GPU:0', device_type='GPU')
```
#### podman
```
$ podman run -e TF_CPP_MIN_LOG_LEVEL=1 -e LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu --runtime nvidia --rm tensorflow/tensorflow:2.8.0-gpu python -c 'import tensorflow as tf

devices = tf.config.list_physical_devices("GPU")
assert devices, "no GPU devices found"

print("\n".join(map(repr, devices)))
'
PhysicalDevice(name='/physical_device:GPU:0', device_type='GPU')
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172336
base-commit: 51949788a3aca393c614f7de32e58fbc94d415f3
