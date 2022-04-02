From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sat, 02 Apr 2022 16:04:42 +0000
Message-ID: <166784.c1086669019@nixpkgs.nixlore.dev>
In-Reply-To: <166784@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086669019
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be an idea to use passthru
> ... another option is to make a `cudaPackages` for each cuda version

Indeed, we've been considering both, the first as a temporary fix, and the latter as a longer-term solution.
In this PR the `passthru` is used for `assert`s which should already somewhat improve the experience.
Note that just dropping `cudatoolkit` argument in e.g. `pytorch/default.nix` and using the `passthru` does not eliminate the need for `assert`s, because all of `magma`, `nccl`, and `cudnn` bring in their `cudatoolkit` and need to be consistent.
The `cudaPackages` is probably the best UX we can get at the moment

> For example, having cudnn in the passthru of cudatoolkit 

Hmm, I see. Currently it's the other way around (cudnn has cudatoolkit in passthru). Also, there are several releases of cudnn in nixpkgs. Again, `cudaPackages` seems to be a solution
