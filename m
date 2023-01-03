From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwprocapture: fix compile on new GCC and new linux kernel
Date: Tue, 03 Jan 2023 19:31:12 +0000
Message-ID: <176013.c1370147772@nixpkgs.nixlore.dev>
In-Reply-To: <176013@nixpkgs.nixlore.dev>
References: <176013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176013#issuecomment-1370147772
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after rebasing on master and unmarking the package as broken 
`nix build ".#linuxPackages_latest.mwprocapture" --impure` fails

```
mwprocapture> /build/ProCaptureForLinux_4236/src/sources/avstream/alsa.c:697:13: error: implicit declaration of function 'snd_dma_continuous_data' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
mwprocapture>   697 |             snd_dma_continuous_data(GFP_KERNEL),
mwprocapture>       |             ^~~~~~~~~~~~~~~~~~~~~~~
```
