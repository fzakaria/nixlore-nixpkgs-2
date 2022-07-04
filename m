From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Embedded target triplets (system, config) are used and interpreted incorrectly
Date: Mon, 04 Jul 2022 02:23:09 +0000
Message-ID: <165836.c1173269470@nixpkgs.nixlore.dev>
In-Reply-To: <165836@nixpkgs.nixlore.dev>
References: <165836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165836#issuecomment-1173269470
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `arm-none-eabi{,hf}`

Do the autotools actually understand the `hf` in `arm-*-eabihf`, or are they just parroting it back?  For example,

```
$ ./config.sub arm-linux-eabicrazypants
arm-unknown-linux-eabicrazypants
```

Grepping `autoconf` for `eabihf` the only mention I can find is specific to `glibc` on FreeBSD, which makes it seem like `eabihf` is a FreeBSD thing that autoconf is acknowledging rather than something that works on other kernels...
