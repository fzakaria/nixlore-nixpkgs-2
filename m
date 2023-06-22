From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ucx: enableCuda in an overlay causes infinite recursion
Date: Thu, 22 Jun 2023 13:27:39 +0000
Message-ID: <239182.c1602639563@nixpkgs.nixlore.dev>
In-Reply-To: <239182@nixpkgs.nixlore.dev>
References: <239182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239182#issuecomment-1602639563
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `cuda_compat` is an ARM only library: https://github.com/NixOS/nixpkgs/blob/437d2a8aac9e3b1f35eff77cd0bb03efca7afd96/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.8.0.json#L38-L48

It’s also worth noting that it’s new to 11.8, maybe to help support older CUDA code on the ARM-based Grace Hopper chip? That’s why we didn’t see this failure before.
