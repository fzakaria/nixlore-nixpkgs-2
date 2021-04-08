From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.h5py: 3.1.0 -> 3.2.1
Date: Thu, 08 Apr 2021 22:04:42 +0000
Message-ID: <118844.c816260396@nixpkgs.nixlore.dev>
In-Reply-To: <118844@nixpkgs.nixlore.dev>
References: <118844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118844#issuecomment-816260396
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118844` at 0f56dbe1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.clifford
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.tensorflow-probability
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- ...

  2 packages failed to build:

- python38Packages.hickle <https://gist.github.com/4201959e478a251ac765330e443e49d4>
- python39Packages.hickle <https://gist.github.com/18e312a79276327931fa7aacb995ace9>

  30 packages skipped due to time constraints:

- gpt2tc
- python38Packages.baselines
- python38Packages.caffe
- python38Packages.dipy
- python38Packages.edward
- python38Packages.mask-rcnn
- python38Packages.nilearn
- python38Packages.pywick
- python38Packages.scikit-tda
- python38Packages.sfepy
- ...

  55 packages built successfully:

- python38Packages.Keras
- python38Packages.annoy
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.bayespy
- python38Packages.dicom2nifti
- python38Packages.h5netcdf
- python38Packages.h5py
- python38Packages.h5py-mpi
- python38Packages.keras-applications
- python38Packages.meshio
- python38Packages.nibabel
- python38Packages.nipy
- python38Packages.nipype
- python38Packages.nitime
- python38Packages.phonopy
- python38Packages.pybids
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.python-openems
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.radio_beam
- python38Packages.reproject
- python38Packages.sumo
- python38Packages.sunpy
- python39Packages.Keras
- python39Packages.annoy
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.bayespy
- python39Packages.dicom2nifti
- python39Packages.h5netcdf
- python39Packages.h5py
- python39Packages.h5py-mpi
- python39Packages.keras-applications
- python39Packages.meshio
- python39Packages.nibabel
- python39Packages.nipy
- python39Packages.nipype
- python39Packages.nitime
- python39Packages.phonopy
- python39Packages.pybids
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.python-openems
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.radio_beam
- python39Packages.reproject
- python39Packages.sumo
- python39Packages.worldengine
- visidata

  4 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/h5py/default.nix:1:27:
```
  |
1 | { lib, fetchPypi, isPy27, python, buildPythonPackage, pythonOlder
  |                           ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/h5py/default.nix:2:51:
```
  |
2 | , numpy, hdf5, cython, six, pkgconfig, unittest2, fetchpatch
  |                                                   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- openssh-8.5p1

Near pkgs/development/python-modules/h5py/default.nix:39:3:
```
   |
39 |   checkInputs = lib.optional isPy27 unittest2 ++ [ pytestCheckHook openssh ];
   |   ^
```
Near pkgs/development/python-modules/h5py/default.nix:43:3:
```
   |
43 |   propagatedBuildInputs = [ numpy six]
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/h5py/default.nix:49:3:
```
   |
49 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
