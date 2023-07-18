From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Tue, 18 Jul 2023 09:10:12 +0000
Message-ID: <228018.c1639838224@nixpkgs.nixlore.dev>
In-Reply-To: <228018@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#issuecomment-1639838224
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> MIPS offers vmlinux, vmlinuz, and uImage. vmlinuz and uImage should both be reference-free, but I don't know enough about how MIPS boots to know whether either of those would be sensible default targets.

`make vmlinuz` requires `CONFIG_SYS_SUPPORTS_ZBOOT`, which isn't supported by all mips machines.  Specifically Cavium Octeon routers, the most popular mips64 machines, don't have `CONFIG_SYS_SUPPORTS_ZBOOT` (the vendor-supplied bootloader is simply awful).

So `make vmlinuz` gives you:

```
CONFIG_SYS_SUPPORTS_ZBOOT is not enabled
```

I tried `make uImage` but it appears that is the same as `make vmlinux`, plus perhaps additional steps afterwards.  It's also uboot-specific?

> So even though I don't like it, ack to stripping manually on PowerPC.

@alyssais would you please update your review to reflect this?  It still shows the big-red-changes-requested-of-doom.
