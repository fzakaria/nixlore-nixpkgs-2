From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/intel: add opencl option
Date: Sun, 05 Mar 2023 14:34:16 +0000
Message-ID: <219657.c1455109192@nixpkgs.nixlore.dev>
In-Reply-To: <219657@nixpkgs.nixlore.dev>
References: <219657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219657#issuecomment-1455109192
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenCL on intel is messy, I believe this is the support table as it currently exists:

| pkg | CPU | GPU | Notes |
| ---  | --- | --- | --- |
| `intel-compute-runtime` | no | yes | since `Broadwell` 5th gen, open source |
| `intel-ocl` | yes | no[^1] | since `Ivy Bridge` 3rd gen, closed source, deprecated |
| `beignet` | no | yes | since `Ivy Bridge` 3rd gen, open source, deprecated |
| `intel-opencl-runtime` | yes[^2] | no | newer releases are only available as an SDK, not available in `nixpkgs` |

[^1]: the source includes an icd for the GPU driver, but it does not implement the opencl-loader spec correctly.
[^2]: according to the arch wiki, it supports non-intel CPUs as well.
