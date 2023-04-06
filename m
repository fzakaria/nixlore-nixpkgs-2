From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.openmm: causes ImportError when imported before other modules
Date: Thu, 06 Apr 2023 14:40:39 +0000
Message-ID: <224831.c1499176486@nixpkgs.nixlore.dev>
In-Reply-To: <224831@nixpkgs.nixlore.dev>
References: <224831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224831#issuecomment-1499176486
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, #216577 only hits you if you compile the OpenCL kernels, so if disabling OpenCL in OpenMM is an option for you, you should be able to use plain `stdenv` and `gfortran` and work around the python import issue.

Ah, thanks! I don't need the OpenCL kernels, so this is an option for me. Confirmed that disabling OpenCL and overriding to use the default stdenv and gfortran is a solution:

```shell
nix-shell -E 'with import ./. {}; (python3.withPackages (ps: [(ps.openmm.override { inherit stdenv gfortran; enableOpencl = false; }) ps.scipy])).env' --command 'python -c "import openmm; from scipy import optimize"'
```
(no errors) :tada:
