From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sun, 03 Apr 2022 02:25:58 +0000
Message-ID: <166784.c1086762659@nixpkgs.nixlore.dev>
In-Reply-To: <166784@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086762659
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relaying a conversation from [`#cuda:matrix.org`](https://matrix.to/#/#cuda:nixos.org), there's an alternative pathway.
Instead of keeping `cudatoolkit = cudatoolkit_10` and passing custom cuda, cudnn, magma and nccl to pytorch, we can do:

- Major updates for both cuda and cudnn in this PR, fixing pytorch and cupy
  
  In particular:
  - `cudatoolkit = cudatoolkit_11 = cudatoolkit_11_4`
  - `cudnn = cudnn_8_3_cudatoolkit_11`

  There's a jobset running for this combination: [143](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/143). But I've already verified that the current pytorch (1.10) builds with cuda 11.3 and 11.4 (reminder: it has been failing with 11.5 and, apparently, 11.1; the `EmbeddingBag.cu` error)

  We revert passing additional arguments in the call to the pytorch derivation (`cudatoolkit`, ..., `nccl`), simplifying the PR and keeping the simple interface for overlays. This we would otherwise still do later, because `pytorch=1.11` wouldn't require overriding
- When pytorch 1.11 (now in staging) reaches master, we set `cudatoolkit_11 = cudatoolkit_11_5`, which is a minor update from 11.4 to 11.5 (context: the new pytorch doesn't have trouble building with cuda 11.5)

I think in this case there will be exactly one package left that still uses cuda 10 (seems to be `libtensorflow-bin`)

I'm not opposed to either solution. I prefer this alternative
