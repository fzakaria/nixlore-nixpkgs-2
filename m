From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc 1.49.0 install failed on macOS
Date: Thu, 18 Feb 2021 17:18:26 +0000
Message-ID: <113607.c781502689@nixpkgs.nixlore.dev>
In-Reply-To: <113607@nixpkgs.nixlore.dev>
References: <113607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113607#issuecomment-781502689
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to replicate this. On my system:
```
uname -a
Darwin MacBookPro.local 19.6.0 Darwin Kernel Version 19.6.0: Thu Jun 18 20:49:00 PDT 2020; root:xnu-6153.141.1~1/RELEASE_X86_64 x86_64
```
nixpkgs-21.05pre270240.82abb66345f:
```
nix-env -iA nixpkgs.rustc
warning: name collision in input Nix expressions, skipping '/Users/marek/.nix-defexpr/channels_root/nixpkgs'
replacing old 'rustc-1.49.0'
installing 'rustc-1.49.0'
these paths will be fetched (181.01 MiB download, 1234.96 MiB unpacked):
  /nix/store/306w25v84w2y7gpcxp5d46qgmz2wpmzx-llvm-11.0.1
  /nix/store/5kmim82qnwgbp33acbd34n90wvylnrqf-libc++-5.0.2
  /nix/store/d9rw3sk2lir1g5k8lj3rcp0kl0wcmavh-llvm-11.0.1-lib
  /nix/store/dmzprsy4dvy04hla52v5xc5faav793ha-rustc-1.49.0-doc
  /nix/store/kad1m5p08y22fjizzzxxy5hswqcai3c5-libxml2-2.9.10
  /nix/store/l9n8d3vplq7vj7y7ryh5yz609vwm0fs5-rustc-1.49.0
  /nix/store/lsf0a0ssg9igr6yw9251p7gimn0kdysg-rustc-1.49.0-man
  /nix/store/wynw40p83ni59r9w0qa0fnpgj0sx3msd-libc++abi-5.0.2
copying path '/nix/store/dmzprsy4dvy04hla52v5xc5faav793ha-rustc-1.49.0-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/wynw40p83ni59r9w0qa0fnpgj0sx3msd-libc++abi-5.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kad1m5p08y22fjizzzxxy5hswqcai3c5-libxml2-2.9.10' from 'https://cache.nixos.org'...
copying path '/nix/store/5kmim82qnwgbp33acbd34n90wvylnrqf-libc++-5.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/d9rw3sk2lir1g5k8lj3rcp0kl0wcmavh-llvm-11.0.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/lsf0a0ssg9igr6yw9251p7gimn0kdysg-rustc-1.49.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/306w25v84w2y7gpcxp5d46qgmz2wpmzx-llvm-11.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l9n8d3vplq7vj7y7ryh5yz609vwm0fs5-rustc-1.49.0' from 'https://cache.nixos.org'...
building '/nix/store/fp8j6i44kiq1wlssmn3iy9f5k3gqf41l-user-environment.drv'...
created 418 symlinks in user environment
```
nixpkgs-21.03pre265561.9d6fd2ba135:
```
 nix-env -iA nixpkgs.rustc
installing 'rustc-1.49.0'
these paths will be fetched (180.50 MiB download, 1233.60 MiB unpacked):
  /nix/store/189i8cpfdr758nplhviw59qcp539q4l2-rustc-1.49.0
  /nix/store/62pzc9y2vb9vjkvwkxcldy069v33l1d6-llvm-11.0.1-lib
  /nix/store/d77sn5i46czmw4dff0giwdy2sbq9zyy4-rustc-1.49.0-doc
  /nix/store/rvjj233rx5dsm96j81rzdz57jr7rs46c-rustc-1.49.0-man
  /nix/store/vn46n80aq09grwhzxi5ag83p5a6hsv2l-llvm-11.0.1
  /nix/store/yirk5kdf4r5qrfgfknv8q23xjv8kbnjv-libc++abi-5.0.2
  /nix/store/zw5gpaacfvrlhkxlyh67m6qax8kcw22c-libc++-5.0.2
copying path '/nix/store/d77sn5i46czmw4dff0giwdy2sbq9zyy4-rustc-1.49.0-doc' from 'https://cache.nix
copying path '/nix/store/yirk5kdf4r5qrfgfknv8q23xjv8kbnjv-libc++abi-5.0.2' from 'https://cache.nixo
copying path '/nix/store/62pzc9y2vb9vjkvwkxcldy069v33l1d6-llvm-11.0.1-lib' from 'https://cache.nixo
copying path '/nix/store/zw5gpaacfvrlhkxlyh67m6qax8kcw22c-libc++-5.0.2' from 'https://cache.nixos.o
copying path '/nix/store/vn46n80aq09grwhzxi5ag83p5a6hsv2l-llvm-11.0.1' from 'https://cache.nixos.or
copying path '/nix/store/rvjj233rx5dsm96j81rzdz57jr7rs46c-rustc-1.49.0-man' from 'https://cache.nix
copying path '/nix/store/189i8cpfdr758nplhviw59qcp539q4l2-rustc-1.49.0' from 'https://cache.nixos.o
building '/nix/store/gh5bw8ginj06gy9ypxnaavckcp1gpv5z-user-environment.drv'...
created 418 symlinks in user environment
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.03pre265561.9d6fd2ba135"`
 - channels(marek): `"nixpkgs-21.05pre270240.82abb66345f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

 @nasyxx Could you please try to run this?

 ```
 $ nix-channel --update && nix-env -iA nixpkgs.rustc
 ```
