From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.3.1 -> 4.6.1
Date: Wed, 30 Mar 2022 11:24:38 +0000
Message-ID: <164116.c1083008209@nixpkgs.nixlore.dev>
In-Reply-To: <164116@nixpkgs.nixlore.dev>
References: <164116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164116#issuecomment-1083008209
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this PR [broke build](https://hydra.nixos.org/log/fm936jkns3pzcj6d7ab0mkbnfr7r4yl7-powerdns-4.6.1.drv) on i686-linux.  You might want to just drop support by some kind of eval failure for `hostPlatform.is32bit`.

But it probably is fixable, too.  IIRC our toolchain (glibc?) does support 64-bit time on 32-bit platforms by defining some C preprocessor symbol.
