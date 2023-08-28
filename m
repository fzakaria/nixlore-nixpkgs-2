From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.7.1 -> 2.7.2
Date: Mon, 28 Aug 2023 02:06:44 +0000
Message-ID: <251872.c1694891644@nixpkgs.nixlore.dev>
In-Reply-To: <251872@nixpkgs.nixlore.dev>
References: <251872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251872#issuecomment-1694891644
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passed `nix-cuda-test` at https://github.com/connorbaker/nix-cuda-test.
```console
$ nix run .#nix-cuda-test --override-input nixpkgs github:nixos/nixpkgs/d9faf957f472d8f40818ca16f6826cb3783e22f7 -L
warning: not writing modified lock file of flake 'git+file:///home/connorbaker/nix-cuda-test':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/cf795c35039b544a66a29a9ad3cd4d37bd1d6cb3' (2023-08-21)
  → 'github:nixos/nixpkgs/d9faf957f472d8f40818ca16f6826cb3783e22f7' (2023-08-28)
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
Epoch 9: 100%|██████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:17<00:00, 10.04it/s, v_num=4, train_loss=2.310, val_loss=2.310]`Trainer.fit` stopped: `max_epochs=10` reached.                                                                                                                                                                                                      
Epoch 9: 100%|██████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 781/781 [01:20<00:00,  9.69it/s, v_num=4, train_loss=2.310, val_loss=2.310]
```
