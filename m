From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudatoolkit: switch to autoPatchelf
Date: Wed, 05 Apr 2023 11:10:00 +0000
Message-ID: <178440.c1497311218@nixpkgs.nixlore.dev>
In-Reply-To: <178440@nixpkgs.nixlore.dev>
References: <178440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178440#issuecomment-1497311218
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dobriy den' @SomeoneSerge. I've recently updated nixpkgs channel confugration and xmrig-cuda library that depends on cuda - just stopped working with this error: `failed to open libnvrtc-builtins.so.11.7`, even if this file is presented in `nvidia_x11` output: `/nix/store/9pp2hm8y83zi523shr6lli1jsaqd6krg-nvidia-x11-525.89.02-6.1.15/lib/libnvidia-ml.so` 

I fixed it by downgrading nixpkgs to `7018cf78c618e0a8ec4369c587319f51cb7b19b0`
You can see my derivation here: https://github.com/MrFoxPro/nix/blob/cuda-bug/drv/xmrig-cuda.nix
It builds fine, but fails at runtime.

Any ideas how it could be related to this changes? How to fix?
