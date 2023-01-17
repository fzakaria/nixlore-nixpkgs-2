From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnum4 blocks package build on armv7 architectures
Date: Tue, 17 Jan 2023 03:54:14 +0000
Message-ID: <211120.c1384799791@nixpkgs.nixlore.dev>
In-Reply-To: <211120@nixpkgs.nixlore.dev>
References: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1384799791
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, cross-build builds something.

```
>> file  /nix/store/kqfy2fg2ga9b9g7lk0h9i4462p1q1lbp-hello-armv7l-unknown-linux-gnueabihf-2.12.1/bin/hello
/nix/store/kqfy2fg2ga9b9g7lk0h9i4462p1q1lbp-hello-armv7l-unknown-linux-gnueabihf-2.12.1/bin/hello: ELF 32-bit LSB executable, A
RM, EABI5 version 1 (SYSV), dynamically linked, interpreter /nix/store/s9alhnp7zb4pbjlp1ap730drmr3w50lb-glibc-armv7l-unknown-li
nux-gnueabihf-2.35-224/lib/ld-linux-armhf.so.3, for GNU/Linux 3.10.0, not stripped
```

One thing I may suggest is to try is to build `/bin/sh` _statically_ yourself and try to mount it using `sandbox-paths` into /bin/sh of the sandbox.
