From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: 2.4.1 -> 3.0.1
Date: Sun, 01 Nov 2020 16:52:25 +0000
Message-ID: <98670.c720117929@nixpkgs.nixlore.dev>
In-Reply-To: <98670@nixpkgs.nixlore.dev>
References: <98670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98670#issuecomment-720117929
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Daniel Schaefer <notifications@github.com> writes:
> @JohnAZoidberg requested your review on: NixOS/nixpkgs#98670 tpm2-tss: 2.4.1 -&gt; 3.0.1.

I built and tested the updated package manually against my local TPM2
using tpm2-abrmd (the userspace resource manager daemon), tpm2-pkcs11
and tpm2-tools:
```bash
~> export LD_LIBRARY_PATH="/nix/store/wdfjibdniga5fiahdp121vrmc4yj0bnn-tpm2-tss-3.0.1/lib:/nix/store/9h7qsa578y6r2m5dfs4vp0625q4lm8w5-tpm2-abrmd-2.3.2/lib"
~> ldd /nix/store/lk1ibq391xl3ld7v5bq2p85hm109vcwg-tpm2-tools-4.1.3/bin/.tpm2_getrandom-wrapped
        linux-vdso.so.1 (0x00007ffdf97f2000)
        libtss2-esys.so.0 => /nix/store/wdfjibdniga5fiahdp121vrmc4yj0bnn-tpm2-tss-3.0.1/lib/libtss2-esys.so.0 (0x00007fc0508d6000)
        libtss2-mu.so.0 => /nix/store/wdfjibdniga5fiahdp121vrmc4yj0bnn-tpm2-tss-3.0.1/lib/libtss2-mu.so.0 (0x00007fc050889000)
        libcrypto.so.1.1 => /nix/store/sam8yfm0pjwwrw4w2iqnq2grfggswn41-openssl-1.1.1g/lib/libcrypto.so.1.1 (0x00007fc05059c000)
        libtss2-tctildr.so.0 => /nix/store/wdfjibdniga5fiahdp121vrmc4yj0bnn-tpm2-tss-3.0.1/lib/libtss2-tctildr.so.0 (0x00007fc050592000)
        libtss2-rc.so.0 => /nix/store/wdfjibdniga5fiahdp121vrmc4yj0bnn-tpm2-tss-3.0.1/lib/libtss2-rc.so.0 (0x00007fc050588000)
        libc.so.6 => /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libc.so.6 (0x00007fc0503c7000)
        libtss2-sys.so.1 => /nix/store/wdfjibdniga5fiahdp121vrmc4yj0bnn-tpm2-tss-3.0.1/lib/libtss2-sys.so.1 (0x00007fc05039d000)
        libdl.so.2 => /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libdl.so.2 (0x00007fc050398000)
        libpthread.so.0 => /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libpthread.so.0 (0x00007fc050377000)
        /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007fc05097a000)
~> tpm2_getrandom --hex 32
45a84c81101446b3d2237e7810661c3f0a5490d7da3570df2c4c0a66a6c99b6f
```
Everything seems to work fine, I've noticed no breaking changes in my tests.

Thanks for the update @delroth!
