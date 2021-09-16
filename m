From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Thu, 16 Sep 2021 03:48:19 +0000
Message-ID: <136655.c920553074@nixpkgs.nixlore.dev>
In-Reply-To: <136655@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#issuecomment-920553074
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a side note, how are tests that require CUDA/GPU access handled in the nix testing ecosystem? I've found that the nix build environment blocks access to the GPU, which really inhibits writing tests for GPU-enabled code.

Yeah I think currently there is no testing on GPU, it all has to happen out-of-band on the resulting packages which isn't ideal. Locally I've found that I can add /run/opengl-driver/lib, /dev/nvidia0, /dev/nvidiactl, etc to extra-sandbox-paths to enable this, and I think it would be good to standardize this in nixpkgs if possible. I think nvcc automatically builds native code for detected GPUs though, so for reproducibility we might need to watch out for that.
