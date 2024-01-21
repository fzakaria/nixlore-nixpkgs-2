From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel cannot be linked with the wrapped lld
Date: Sun, 21 Jan 2024 13:40:47 +0000
Message-ID: <242244.c1902633052@nixpkgs.nixlore.dev>
In-Reply-To: <242244@nixpkgs.nixlore.dev>
References: <242244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242244#issuecomment-1902633052
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nickdesaulniers 

> Note: it's not clear to my why setting the path to the dynamic loader explicitly would result in those error messages.

take a look at this kernel linker script:

```
SECTIONS
{
	. = 0;
	.bstext		: { *(.bstext) }
	.bsdata		: { *(.bsdata) }

	. = 495;
	.header		: { *(.header) }
	.entrytext	: { *(.entrytext) }
	.inittext	: { *(.inittext) }
	.initdata	: { *(.initdata) }
	__end_init = .;

```

it has hard coded addresses for sections. lld putting an `.interp` section at the start would mess up the addresses.

the cause is `ld.lld` adds `.interp` in cases `ld.bfd` doesn't. I think the fix is either add `--no-dynamic-linker` to kernel LDFLAGS (`--dynamic-linker /dev/null` won't work btw); or make `ld.lld` behave the same as `ld.bfd` (llvm/llvm-project#78873). I don't know which one's the better solution.
