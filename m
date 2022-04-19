From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix python3Packages.jaxlibWithCuda
Date: Tue, 19 Apr 2022 06:19:11 +0000
Message-ID: <169279.c1102135649@nixpkgs.nixlore.dev>
In-Reply-To: <169279@nixpkgs.nixlore.dev>
References: <169279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169279#issuecomment-1102135649
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immediately before this PR (632f99a), I'm seeing the following failures:
```
error: build of '/nix/store/0g0j6ribidfb6hs6nannzdb4afqpffkv-python3.9-pytorch-1.11.0.drv', '/nix/store/10clk0xiwa1v53lzakdqxqx5shwy8awi-python3.10-pytorch-1.11.0.drv', '/nix/store/3d4na73ldkv7izx719hf4lamd8kvjq4h-ethminer-0.19.0.drv', '/nix/store/77ibcsg0hcllg818fs0sjrb27w2bb6hc-magma-2.5.4.drv', '/nix/store/8n2a6bfx5rvvi0szyjfnz12alha8malk-librealsense-2.45.0.drv', '/nix/store/a9l3hd1la4jnkgszqxjrivhlsa8jjmak-colmap-3.7.drv', '/nix/store/fqychfb4cj2xz4kkaap2zc8r73mj2gr2-librealsense-2.45.0.drv', '/nix/store/hr5rm6zid1fhfn18s20abcy42v2ba4bs-xpra-4.3.2.drv', '/nix/store/l5j5jbgf5g7s2c4ggf6c6f2i0c64c8s7-python3.9-cupy-10.3.1.drv', '/nix/store/p49kab2na0vm2zirca4d01ky6vymj229-librealsense-2.45.0.drv', '/nix/store/rfpn7wsi1aw9lsk20gja5lqwn5sjqz16-gromacs-2022.drv', '/nix/store/s0pficr5z624aag48cqadg5dqb8rf488-forge-1.0.4.drv', '/nix/store/w8p2cn09x4aymgpjv0gsiciw00j96kdq-python3.10-cupy-10.3.1.drv', '/nix/store/z6achqz3lc5n2cjibx4ag311ma1y0i66-katago-1.11.0.drv' failed
```
Pretty printed:
* colmap-3.7
* ethminer-0.19.0
* forge-1.0.4
* gromacs-2022
* katago-1.11.0
* librealsense-2.45.0
* librealsense-2.45.0
* librealsense-2.45.0
* magma-2.5.4
* python3.10-cupy-10.3.1
* python3.10-pytorch-1.11.0
* python3.9-cupy-10.3.1
* python3.9-pytorch-1.11.0
* xpra-4.3.2

which means that the new failures are 
- [x] gpu-burn
- [x] python310Packages.pyrealsense2WithCuda
- [x] cupy
