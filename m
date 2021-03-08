From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SIGILL in pytorch
Date: Mon, 08 Mar 2021 18:47:17 +0000
Message-ID: <115425.c792986395@nixpkgs.nixlore.dev>
In-Reply-To: <115425@nixpkgs.nixlore.dev>
References: <115425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115425#issuecomment-792986395
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that [some of the Hydra machines](https://discourse.nixos.org/t/supported-instruction-sets/10755/3) are Opteron 6100 machines that do not even support SSE4.1.

I don't think it is feasible to compile PyTorch pre-SSE4.1, since at least one of its dependencies (oneDNN) does not support pre-SSE4.2 machines (or at least the last time I tried to fix SIGILL in tests in oneDNN). Also, it would be pretty detrimental for machine learning libraries to compile it and its dependencies against such an old baseline. (Of course, many of the libraries dynamically select kernels based on the instruction set.)

I think the preferred solution would be to be able to exclude these Hydra builders based on the platform. I have recently submitted a [PR](https://github.com/NixOS/nix/pull/4551) to Nix to add the new platform levels defined in the x86_64 ELF ABI as extra platforms. But I didn't have time yet to look how this could be adopted in nixpkgs.)
