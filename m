From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Mon, 23 Oct 2023 12:29:45 +0000
Message-ID: <197885.c1775085623@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1775085623
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I just didn't commit the change to `torchWithRocm` since it doesn't work :)

> Try this: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1419995566

It works fine:

```
CUDA support: True (Should be "True")
CUDA version: None (Should be "None")
HIP version: 5.7.31921- (Should contain "5.7")
Current CUDA device ID: 0
Current CUDA device name: AMD Radeon RX 7900 XTX (Should be AMD, not NVIDIA)
mul_sum(x, x):   92.7 us
mul_sum(x, x):    5.2 us
bmm(x, x):      430.9 us
bmm(x, x):        8.7 us
```

But I still have the error when trying to use diffusers or even when trying to run my [custom network](https://github.com/pointsgame/oppai-rs/blob/master/zero-torch/oppai_net.py) (I vaguely remember I saw somebody mentioned the same error when trying to use conv2d layer specifically,  EDIT: found it: https://discuss.pytorch.org/t/error-while-using-conv2d/180807 - the example from there doesn't work for me either, but it just segfaults my python EDIT2: actually it produces the same error if HSA_OVERRIDE_GFX_VERSION is removed).
