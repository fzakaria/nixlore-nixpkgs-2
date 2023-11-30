From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Thu, 30 Nov 2023 15:13:24 +0000
Message-ID: <259068.c1833973485@nixpkgs.nixlore.dev>
In-Reply-To: <259068@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#issuecomment-1833973485
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build and run PyTorch to train a small model:
```console
$ nom build github:ConnorBaker/nix-cuda-test#nix-cuda-test --override-input nixpkgs "github:GaetanLepage/nixpkgs/63c61609df86dbb0dc581f80afe80f870e62d3f6" --builders ''
$ ./result/bin/nix-cuda-test
Seed set to 42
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
Epoch 9: 100%|████████████████████████████████████████████████████████████████████████████████| 781/781 [01:28<00:00,  8.83it/s, v_num=29, train_loss=2.350, val_loss=2.330]`Trainer.fit` stopped: `max_epochs=10` reached.                                                                                                                             
Epoch 9: 100%|████████████████████████████████████████████████████████████████████████████████| 781/781 [01:30<00:00,  8.65it/s, v_num=29, train_loss=2.350, val_loss=2.330]
```
Notably, `torch.compile` doesn't work, failing with an error about a missing function. I suspect this is because it needs to be bumped separately. However, I don't think that should be a blocker for this PR. I've opened a packaging request to track that here: #271212.

@SomeoneSerge @samuela @Madouura barring any surprise developments I plan to merge this tomorrow. Is that acceptable?
