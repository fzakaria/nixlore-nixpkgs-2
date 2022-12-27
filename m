From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: init at 1.0.4
Date: Tue, 27 Dec 2022 16:47:17 +0000
Message-ID: <205008.c1366038577@nixpkgs.nixlore.dev>
In-Reply-To: <205008@nixpkgs.nixlore.dev>
References: <205008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205008#issuecomment-1366038577
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2e078c2 builds on aarch64-darwin. And it runs, too (it is _so_ much better than whisper… yeesh — whisper in nixpkgs uses release pytorch, which doesn't support the M1 GPU, and this CPU-only variant is _still_ much faster).

Great job

Edit: I only tried the main executable. I downloaded the model with the following:

```zsh
nix-prefetch-url --name ggml-medium.en.bin \
  https://huggingface.co/datasets/ggerganov/whisper.cpp/resolve/main/ggml-medium.en.bin
```

It would be great to include ~~[whisper.cpp/convert-pt-to-ggml.py at master · ggerganov/whisper.cpp](https://github.com/ggerganov/whisper.cpp/blob/ac521a566ea6a79ba968c30101140db9f65d187b/models/convert-pt-to-ggml.py)~~ [whisper.cpp/convert-h5-to-ggml.py at master · ggerganov/whisper.cpp](https://github.com/ggerganov/whisper.cpp/blob/ac521a566ea6a79ba968c30101140db9f65d187b/models/convert-h5-to-ggml.py) in the next version.
