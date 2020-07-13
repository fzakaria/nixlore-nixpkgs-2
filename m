From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-blis: init at 2.2
Date: Mon, 13 Jul 2020 09:44:53 +0000
Message-ID: <92981.c657450725@nixpkgs.nixlore.dev>
In-Reply-To: <92981@nixpkgs.nixlore.dev>
References: <92981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92981#issuecomment-657450725
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out. There is an error in the selection of `CFLAGS` that causes the `zen` kernels (which are also used on some Intel CPUs) to be compiled with Skylake X optimizations when the `x86_64` configuration is chosen. This introduces some AVX-512 instructions in the kernel (`vextractf64x2`), interestingly, this does not fail on my Zen 2 machine.

The reason that the kernel selection fails is that `x86_64` does not actually contain `zen`, so the kernel cannot be compiled with `-march=zen`. Adding `zen` (and `zen2`) to the `amd64`/`x86_64` kernel leads to another error. I'll try to see if this is easily fixable.
