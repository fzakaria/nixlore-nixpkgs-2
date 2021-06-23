From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: 465.31 -> 470.42.01
Date: Wed, 23 Jun 2021 15:22:44 +0000
Message-ID: <127812.c866932856@nixpkgs.nixlore.dev>
In-Reply-To: <127812@nixpkgs.nixlore.dev>
References: <127812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127812#issuecomment-866932856
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ronthecookie you might be experiencing a cache issue. If I build this branch, I get a hash mismatch error:
```
1 bara@hex ~/src/nixpkgs (git)-[nv470] % nix-build -A linuxPackages.nvidia_x11_beta.settings                        :(
these 4 derivations will be built:
  /nix/store/wm3z9fylxxplrjpi7k13jzzrli3f52hr-NVIDIA-Linux-x86_64-470.42.01.run.drv
  /nix/store/6vv86f01j2vn9v4a8gv8c0d0ywzbwirz-nvidia-x11-470.42.01-5.10.45.drv
  /nix/store/w1isk8590aznscb78lwl05bv2k3gd401-source.drv
  /nix/store/0fafq42zyicym67hb2di3nzhcaa892mx-nvidia-settings-470.42.01.drv
building '/nix/store/w1isk8590aznscb78lwl05bv2k3gd401-source.drv'...
building '/nix/store/wm3z9fylxxplrjpi7k13jzzrli3f52hr-NVIDIA-Linux-x86_64-470.42.01.run.drv'...


trying https://us.download.nvidia.com/XFree86/Linux-x86_64/470.42.01/NVIDIA-Linux-x86_64-470.42.01.run
trying https://github.com/NVIDIA/nvidia-settings/archive/470.42.01.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
                                 Dload  Upload   Total   Spent    Left  Speed
100   133  100   133    0     0    658      0 --:--:-- --:--:-- --:--:--   658
100 1205k  100 1205k    0     0   467k      0  0:00:02  0:00:02 --:--:--  907k
unpacking source archive /build/470.42.01.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/w1isk8590aznscb78lwl05bv2k3gd401-source.drv':
         specified: sha256-ghWAIIQvLM9IiPZWIEg0yjyF3y+JMG1il+oxyFTNaVc=
            got:    sha256-Ohbkm7j0/V0kzcxfsHujBkrdnaefneoLutf2Rju2hIQ=
error: 1 dependencies of derivation '/nix/store/0fafq42zyicym67hb2di3nzhcaa892mx-nvidia-settings-470.42.01.drv' failed to build

```

If a hash is already in the store, I think it will not try to download again
