From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: build a single shared library for all bit-depths
Date: Thu, 02 Jul 2020 18:26:39 +0000
Message-ID: <92052.c653158161@nixpkgs.nixlore.dev>
In-Reply-To: <92052@nixpkgs.nixlore.dev>
References: <92052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92052#issuecomment-653158161
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this also works locally on my machine, but I'm out of my depth as far as diagnosing any possible reverse dependency issues:

```
✔ ~/src/github.com/nixos/nixpkgs [:bdd65f3f69d|✔] 
14:21 $ nix run -f default.nix x265
[3 built, 5 copied (34.5 MiB), 7.9 MiB DL]
✔ ~/src/github.com/nixos/nixpkgs [:bdd65f3f69d|✔] 
14:25 $ nix-build -A x265
/nix/store/16lp8nyar1rwx7iz0flvk0kybcnnwwp0-x265-3.2
✘-1 ~/src/github.com/nixos/nixpkgs [:bdd65f3f69d|✔] 
14:25 $ ./result/bin/x265 -V
x265 [info]: HEVC encoder version 3.2
x265 [info]: build info [Linux][GCC 9.3.0][64 bit] 8bit+10bit+12bit
x265 [info]: using cpu capabilities: MMX2 SSE2Fast LZCNT SSSE3 SSE4.2 AVX FMA3 BMI2 AVX2
```
