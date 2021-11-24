From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.xf86videovmware is broken
Date: Wed, 24 Nov 2021 07:58:26 +0000
Message-ID: <147199.c977620957@nixpkgs.nixlore.dev>
In-Reply-To: <147199@nixpkgs.nixlore.dev>
References: <147199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147199#issuecomment-977620957
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what's happening.
`xorg-server-1.20.13-dev/include/xorg/xf86Opt.h`:
```c
Bool bool;
```
and now in some libdrm headers `#include <stdbool.h>` was added, defining the `bool` type.
