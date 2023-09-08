From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Fri, 08 Sep 2023 05:43:30 +0000
Message-ID: <249259.c1711108557@nixpkgs.nixlore.dev>
In-Reply-To: <249259@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#issuecomment-1711108557
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build and train the model I use to verify PyTorch is working: https://github.com/ConnorBaker/nix-cuda-test.
```console
$ nix run --override-input nixpkgs github:NixOS/nixpkgs/f6b0a4826c844c5a6a706402556728845b0f775e .#nix-cuda-test
warning: Git tree '/home/connorbaker/nix-cuda-test' is dirty
warning: not writing modified lock file of flake 'git+file:///home/connorbaker/nix-cuda-test':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/f4ceabbbc7c4d05af9ac354025e7fd31ac65fb0c' (2023-08-31)
  → 'github:NixOS/nixpkgs/f6b0a4826c844c5a6a706402556728845b0f775e' (2023-09-08)
Global seed set to 42
Using bfloat16 Automatic Mixed Precision (AMP)
GPU available: True (cuda), used: True
TPU available: False, using: 0 TPU cores
IPU available: False, using: 0 IPUs
HPU available: False, using: 0 HPUs
Files already downloaded and verified
Files already downloaded and verified
LOCAL_RANK: 0 - CUDA_VISIBLE_DEVICES: [0]

  | Name      | Type             | Params
-----------------------------------------------
0 | criterion | CrossEntropyLoss | 0     
1 | model     | ViT              | 86.3 M
-----------------------------------------------
86.3 M    Trainable params
0         Non-trainable params
86.3 M    Total params
345.317   Total estimated model params size (MB)
Epoch 9: 100%|███████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:29<00:00,  8.74it/s, v_num=11, train_loss=2.340, val_loss=2.310]`Trainer.fit` stopped: `max_epochs=10` reached.                                                                                                                                                                                                    
Epoch 9: 100%|███████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:31<00:00,  8.55it/s, v_num=11, train_loss=2.340, val_loss=2.310]
```
