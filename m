From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] krun updates
Date: Wed, 02 Nov 2022 10:52:11 +0000
Message-ID: <199104.c1300034197@nixpkgs.nixlore.dev>
In-Reply-To: <199104@nixpkgs.nixlore.dev>
References: <199104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199104#issuecomment-1300034197
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build still fails after adding the missing dependencies on aarch64-linux:
```
libkrunfw> /build/cclfeJLb.s: Assembler messages:
libkrunfw> /build/cclfeJLb.s:35: Error: selected processor does not support `aese v13.16b,v4.16b'
libkrunfw> /build/cclfeJLb.s:36: Error: selected processor does not support `aesmc v13.16b,v13.16b'
libkrunfw> /build/cclfeJLb.s:48: Error: selected processor does not support `aese v7.16b,v4.16b'
libkrunfw> /build/cclfeJLb.s:49: Error: selected processor does not support `aesmc v7.16b,v7.16b'
libkrunfw> /build/cclfeJLb.s:52: Error: selected processor does not support `aese v1.16b,v4.16b'
libkrunfw> /build/cclfeJLb.s:53: Error: selected processor does not support `aesmc v1.16b,v1.16b'
libkrunfw> /build/cclfeJLb.s:60: Error: selected processor does not support `aese v11.16b,v4.16b'
libkrunfw> /build/cclfeJLb.s:61: Error: selected processor does not support `aesmc v11.16b,v11.16b'
```
Likely due to us using outdated toolchains for arm.
