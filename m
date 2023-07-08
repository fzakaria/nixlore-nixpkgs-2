From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: drop submodules in favor of Nixpkgs
Date: Sat, 08 Jul 2023 19:33:55 +0000
Message-ID: <239291.c1627474096@nixpkgs.nixlore.dev>
In-Reply-To: <239291@nixpkgs.nixlore.dev>
References: <239291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239291#issuecomment-1627474096
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Dessix as you had asked about potential ways to help with this:

The near-term goal is to be able to build `libtorch` separately from PyTorch. This is something upstream is interested in doing for Conda: <https://github.com/pytorch/pytorch/issues/93081>.

Longer-term, I'd like to be able to build `libtorch_cpu` and `libtorch_cuda` separately, either independently of each other, or with `libtorch_cuda` depending on `libtorch_cpu`. Packaging-wise, that would allow us to re-use the `libtorch_cpu` derivation for GPU-enabled builds, or just for PyTorch directly.

If you wanted to take a look into the targets CMake supports building, and whether we're able to build libtorch_cpu and libtorch_cuda independently of each other, that would be helpful!

Alternatively, if you have any CMake experience, I'd love a second eye on the CMake PRs I've submitted upstream.
