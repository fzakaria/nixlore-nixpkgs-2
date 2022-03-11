From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [proposal] split up `cudatoolkit` package into its constituent pieces
Date: Fri, 11 Mar 2022 21:02:46 +0000
Message-ID: <163704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163704
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Right now `cudatoolkit` is a truly behemoth package with just about every possible CUDA tool under the sun. It is packaged by downloading the `.run`-file based installer, running it, and then copying out the results. This presents a few challenges:
* The corresponding nar file is >2GB which [breaks cache.nixos.org](https://github.com/NixOS/nixos-org-configurations/issues/207).  
* Knowing exactly what tools are included is sometimes unclear and [requires changing things](https://github.com/NixOS/nixpkgs/pull/153542).

### Proposal
Create separate packages for each of the tools, eg. `cudatoolkit_11_6_cupti`, `cudatoolkit_11_6_nvcc`, etc.

@kmittman from Nvidia kindly pointed me to https://developer.download.nvidia.com/compute/cuda/redist/ which would make packaging these pieces individually much easier.

### TODO
This issue is intended to be a proposal for discussion/brainstorming how to best proceed. Some open questions in my mind:
- [ ] How to best migrate existing packages onto the new format? Perhaps we could have a `cudatoolkit_11_6` package that just combines a bunch of small ones to emulate the old behavior?
- [ ] How to package cuDNN? It doesn't seem to be included in /redist/ anywhere.
- [ ] /redist/ only includes releases for 11.0-11.6.1... but we should prob get rid of CUDA 10.x anyways.

cc @NixOS/cuda-maintainers @knedlsepp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163704
