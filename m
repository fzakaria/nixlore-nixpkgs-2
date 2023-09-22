From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.{torch,triton}: two copies of llvm in the closure
Date: Fri, 22 Sep 2023 13:16:35 +0000
Message-ID: <256571.c1731401768@nixpkgs.nixlore.dev>
In-Reply-To: <256571@nixpkgs.nixlore.dev>
References: <256571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256571#issuecomment-1731401768
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought they had moved largely towards building LLVM HEAD

Well since we're bringing this up, there's actually even more divergence: upstream Pytorch wheels are [built against the HEAD of the fork](https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1159045723) of openai/triton, which in turn is built against the HEAD of LLVM. We're rebuilding LLVM for Pytorch anyway, maybe we should use both LLVM and Triton from ROCmSoftwarePlatform/

As for the original issue, we probably just need to override `llvmPackages.mlir`: https://github.com/NixOS/nixpkgs/blob/378c0c69832c350f672a21128b5d2782a29c2d6e/pkgs/development/python-modules/openai-triton/default.nix#L150 ...to use this llvm: https://github.com/NixOS/nixpkgs/blob/378c0c69832c350f672a21128b5d2782a29c2d6e/pkgs/development/python-modules/openai-triton/default.nix#L31-L38


EDIT: But also, idk what exactly the llvm package includes, or how much of that openai/triton actually uses...
