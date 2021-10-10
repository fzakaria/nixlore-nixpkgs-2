From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_python3Packages.pytest-rerunfailures:_10.1_?= =?utf-8?q?=E2=86=92_10.2?=
Date: Sun, 10 Oct 2021 08:16:22 +0000
Message-ID: <141166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141166
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

upstream release 10.2 ([on PyPI](https://pypi.org/project/pytest-rerunfailures/10.2/),  [on GitHub](https://github.com/pytest-dev/pytest-rerunfailures/releases/tag/10.2))
- [Changelog](https://github.com/pytest-dev/pytest-rerunfailures/blob/10.2/CHANGES.rst#102-2021-09-17)
- [all changes since 10.1](https://github.com/pytest-dev/pytest-rerunfailures/compare/10.1...10.2)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix run nixpkgs.nixpkgs-review -c nixpkgs-review wip`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - (there are no executable ones, this is a library)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
    - not applicable, as the change is minor
  - [ ] (Module updates) Added a release notes entry if the change is significant
    - not applicable, as the change is not a module update
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
    - not applicable, as the change is not a module addition
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- pepper
- python38Packages.dask-xgboost
- python38Packages.rl-coach
- python39Packages.dask-xgboost
- python39Packages.rl-coach

  1 package failed to build:

- devpi-client

  84 packages built:

- home-assistant
- intensity-normalization (python39Packages.intensity-normalization)
- opsdroid
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.build
- python38Packages.caffe
- python38Packages.check-manifest
- python38Packages.clifford
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-glm
- python38Packages.dask-image
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.datashader
- python38Packages.distributed
- python38Packages.glymur
- python38Packages.ibm-watson
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imgaug
- python38Packages.intake
- python38Packages.intake-parquet
- python38Packages.intensity-normalization
- python38Packages.mask-rcnn
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-rerunfailures
- python38Packages.reproject
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.sparse
- python38Packages.spectral-cube
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.stytra
- python38Packages.sunpy
- python38Packages.tensorly
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.build
- python39Packages.caffe
- python39Packages.check-manifest
- python39Packages.clifford
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-glm
- python39Packages.dask-image
- python39Packages.dask-jobqueue
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.datashader
- python39Packages.distributed
- python39Packages.glymur
- python39Packages.ibm-watson
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imgaug
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.mask-rcnn
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.pytest-rerunfailures
- python39Packages.reproject
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.sparse
- python39Packages.spectral-cube
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.stytra
- python39Packages.sunpy
- python39Packages.tensorly

---

`devpi-client` fails to build with
```
ERROR: Could not find a version that satisfies the requirement pluggy<1.0,>=0.6.0 (from devpi-client) (from versions: none)
ERROR: No matching distribution found for pluggy<1.0,>=0.6.0
```
during `Executing pipInstallPhase`: [devpi-client.log](https://github.com/NixOS/nixpkgs/files/7317099/devpi-client.log)

`devpi-client` fails to build the same way on `master` (b7e7d35cccea936bc41d9f2602bda3effee97b0a), too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141166
base-commit: 07ee93716cb0d81addd68ea9344970c3cf6f7c11
