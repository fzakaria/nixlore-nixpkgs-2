From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Wed, 22 Mar 2023 01:29:29 +0000
Message-ID: <221652.c1478799400@nixpkgs.nixlore.dev>
In-Reply-To: <221652@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#issuecomment-1478799400
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@junjihashimoto those commits helped!

Trying to use `torch.compile`, I can see that I'm getting permissions errors because it's not executable.

Try adding
```bash
chmod +x $out/lib/<whatever python version>/site-packages/triton/third_party/cuda/bin/ptxas
```
to whatever phase feels appropriate in the triton-bin derivation.

After I did that, I was able to use `torch.compile`! 🎉
