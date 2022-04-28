From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: use -pthread instead of -lpthread
Date: Thu, 28 Apr 2022 13:57:40 +0000
Message-ID: <170399.c1112239270@nixpkgs.nixlore.dev>
In-Reply-To: <170399@nixpkgs.nixlore.dev>
References: <170399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170399#issuecomment-1112239270
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does that change for x86-64_linux?

It shouldn't affect other platforms. In the source code of GCC, `-pthread` [expands to `LD_AS_NEEDED_OPTION " -latomic " LD_NO_AS_NEEDED_OPTION` linker options on riscv](https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/config/riscv/linux.h;h=38803723ba907103d8f6a093b98f0d769528259e;hb=HEAD#l40). On x86_64, `-pthread` only [expands to a `-D_REENTRANT` preprocessing option](https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/config/i386/gnu-user-common.h;h=23b54c5be52510feb7d9383441b4073450b8b4aa;hb=HEAD#l39).
