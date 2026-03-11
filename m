From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_rocm.llvm explore splitting the output
Date: Wed, 11 Mar 2026 15:43:59 +0000
Message-ID: <242401.c4040146306@nixpkgs.nixlore.dev>
In-Reply-To: <242401@nixpkgs.nixlore.dev>
References: <242401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242401#issuecomment-4040146306
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Layout is different today, less overall duplicate /include space in clr's closure.

```
$ nix path-info -r github:nixos/nixpkgs/master#rocmPackages.clr | xargs -i fd --type d --glob 'include' {} 2>/dev/null | xargs du -shc --apparent-size | sort -hk1
…
1.8M    /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/include/
2.3M    /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/
2.8M    /nix/store/vkzs8866xd7lgxq67663jjp7bcrmg815-gcc-prefix-headers/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/
3.9M    /nix/store/byvr3ar22w680ggbdc5xp2iq9rrwav9a-clr-7.2.0/include/
6.8M    /nix/store/25h01lplynxf9s0yh75brdhxzcjv4kzp-linux-headers-6.18.7/include/
7.2M    /nix/store/amk391kqipcpcx00d0vkff8xj4rlj3p5-clang-22.0.0-rocm-lib/lib/clang/22/include/
9.1M    /nix/store/hyla1hvyzv75hnx8jrxwvxncmghbca0x-rocm-toolchain/include/
9.3M    /nix/store/vkzs8866xd7lgxq67663jjp7bcrmg815-gcc-prefix-headers/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/plugin/include/
22M     /nix/store/vkzs8866xd7lgxq67663jjp7bcrmg815-gcc-prefix-headers/include/
66M     total
```
