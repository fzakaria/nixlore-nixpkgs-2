From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build fails during setuptoolsBuildPhase, but nix-shell executes it fine
Date: Thu, 30 Sep 2021 16:33:38 +0000
Message-ID: <139648.c931481981@nixpkgs.nixlore.dev>
In-Reply-To: <139648@nixpkgs.nixlore.dev>
References: <139648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139648#issuecomment-931481981
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`arch_list` is populated by checking the available CUDA devices which is not possible in the nix build sandbox, so it is to be expected that it doesn't succeed when using `nix-build`. Seems like you may need to set `TORCH_CUDA_ARCH_LIST` as well: <https://github.com/pytorch/pytorch/blob/8130157504e4a8d289e8cb0ae57d81da53bb037f/torch/utils/cpp_extension.py#L1582-L1615>
