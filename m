From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 16 Jan 2024 20:10:50 +0000
Message-ID: <216245.c1894439666@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1894439666
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having trouble upgrading and I suspect it's got something to do with `howdy` - does anyone here have any ideas?
```
❯ sudo nix flake update && sudo nixos-rebuild --flake .#TuxedoInfinityBook14Gen8 switch --show-trace
warning: updating lock file '/etc/nixos/flake.lock':
• Updated input 'nixpkgs-unstable':
    'github:NixOS/nixpkgs/9b19f5e77dd906cb52dade0b7bd280339d2a1f3d' (2024-01-13)
  → 'github:NixOS/nixpkgs/c3e128f3c0ecc1fb04aef9f72b3dcc2f6cecf370' (2024-01-15)
building the system configuration...
error: builder for '/nix/store/74wxh6h1a2chpabd5m304lxrl8jz97c3-python3.11-dlib-19.24.2.drv' failed with exit code 139;
       last 10 log lines:
       >   File "/nix/store/7fnhc3nd125lq9vzw6bghsvbnmcc8mc1-python3.11-setuptools-69.0.2/lib/python3.11/site-packages/setuptools/command/test.py", line 223 in run
       >   File "/nix/store/7fnhc3nd125lq9vzw6bghsvbnmcc8mc1-python3.11-setuptools-69.0.2/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 988 in run_command
       >   File "/nix/store/7fnhc3nd125lq9vzw6bghsvbnmcc8mc1-python3.11-setuptools-69.0.2/lib/python3.11/site-packages/setuptools/dist.py", line 963 in run_command
       >   File "/nix/store/7fnhc3nd125lq9vzw6bghsvbnmcc8mc1-python3.11-setuptools-69.0.2/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 969 in run_commands
       >   File "/nix/store/7fnhc3nd125lq9vzw6bghsvbnmcc8mc1-python3.11-setuptools-69.0.2/lib/python3.11/site-packages/setuptools/_distutils/core.py", line 201 in run_commands
       >   File "/nix/store/7fnhc3nd125lq9vzw6bghsvbnmcc8mc1-python3.11-setuptools-69.0.2/lib/python3.11/site-packages/setuptools/_distutils/core.py", line 185 in setup
       >   File "/nix/store/7fnhc3nd125lq9vzw6bghsvbnmcc8mc1-python3.11-setuptools-69.0.2/lib/python3.11/site-packages/setuptools/__init__.py", line 103 in setup
       >   File "setup.py", line 208 in <module>
       >   File "/build/source/nix_run_setup", line 8 in <module>
       > /nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557:  2777 Segmentation fault      (core dumped) /nix/store/asiphbpiy2gmidfm3xbwcikayhs66289-python3-3.11.7/bin/python3.11 nix_run_setup test --no USE_AVX_INSTRUCTIONS
       For full logs, run 'nix log /nix/store/74wxh6h1a2chpabd5m304lxrl8jz97c3-python3.11-dlib-19.24.2.drv'.
error: 1 dependencies of derivation '/nix/store/xp4kn5kryk1kkw2avn3q1nqwjmqraccf-python3-3.11.7-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n65gbhkym84qw91mzzjq5dwd9phw54qz-howdy-unstable-2023-09-14.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mjg2al5fzmx9z9angw8hfd79lpj92raq-chfn.pam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yhvxfa791pgx63033wg92lcasw29qcd5-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j9zlg14qikwss5n5rmy93db6ay058447-nixos-system-Simon-s-Tuxedo-InfinityBook-14-Gen8-23.11.20240115.b8dd8be.drv' failed to build
```
