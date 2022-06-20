From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: make riscv{32,64}-embedded soft-float by default
Date: Mon, 20 Jun 2022 15:33:30 +0000
Message-ID: <178140.c1160592240@nixpkgs.nixlore.dev>
In-Reply-To: <178140@nixpkgs.nixlore.dev>
References: <178140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178140#issuecomment-1160592240
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  According to my findings, this change does not influence binaries built for architectures where some instrinsics are backed by hardware instructions (meaning a libgcc.a built for rv32i without hardware multiplication does not cause binaries linked for rv32imc with hardware multiplication to use the software multiplication implementation)

If this is the case, I have nothing against this change, as we don't have cache for things other than toolchains in binary cache in the first place.

But is there a clear way to build hard-float programs with such a gcc, without tinkering with stdenv and platforms too much?
