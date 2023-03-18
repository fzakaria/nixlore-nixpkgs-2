From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nccl: only ever builds with default version of `cudaPackages`
Date: Sat, 18 Mar 2023 20:36:33 +0000
Message-ID: <221895.c1474986062@nixpkgs.nixlore.dev>
In-Reply-To: <221895@nixpkgs.nixlore.dev>
References: <221895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221895#issuecomment-1474986062
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/c60afb9cbe3390e7b57f1dd553774e79864cea4d/pkgs/development/libraries/science/math/nccl/default.nix#L5

We only expose nccl as `cudaPackages.nccl`. Let's change it to take cudaPackages' individual attributes as arguments, so that `overrideScope'` works properly. Nccl already uses solely the redist packages, so I guess we needn't worry about cuda10
