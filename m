From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 21 Mar 2023 20:48:00 +0000
Message-ID: <221652.c1478559386@nixpkgs.nixlore.dev>
In-Reply-To: <221652@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#issuecomment-1478559386
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @breakds IIRC PyTorch distributes their own builds of Triton from the branch OpenAI maintains for (with?) them: https://github.com/openai/triton/tree/torch-inductor-stable.
> 
> I'll try it out later to see if it works.
> 
> To be clear, I personally don't think a broken `torch.compile` should prevent this from getting merged: from what I remember from trying to package Triton a few months ago, it needs MLIR and a few other things we don't have, as well as some manual patches.

Thanks a lot for the explanation, especially the information about the `torch-inductor-stable` branch. That makes sense to me.

Agree that a broken `torch.compile` shouldn't be a blocker, thought it is an important feature of `torch` and would be nice to have. I tried to package `triton` and hit the problem that `llvm.mlir` not in Nixpkgs yet. I assume #163878 is an ongoing effort to address that.
