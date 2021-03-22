From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit: set cmake flag CUDA_HOST_COMPILER to gcc
Date: Mon, 22 Mar 2021 06:46:21 +0000
Message-ID: <109838.r617188637@nixpkgs.nixlore.dev>
In-Reply-To: <109838@nixpkgs.nixlore.dev>
References: <109838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109838#pullrequestreview-617188637
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good catch! So, the wrapping of `nvcc` does not work with CMake because `FindCUDA` passes `-ccbin` to override the compiler.

I added a small requested change, so that it is a bit clearer what the flag does and where it comes from.
