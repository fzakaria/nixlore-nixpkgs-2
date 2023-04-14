From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Fri, 14 Apr 2023 16:06:39 +0000
Message-ID: <225191.c1508894404@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1508894404
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @amjoseph-nixpkgs as he seems involved in those shenigans :>.

Actually coreboot only needs gnat if you want VGA output on x86 before handoff to the Linux kernel.  Just that one feature uses GNAT; nothing else does.  So I disabled that feature quite some time ago (serial consoles are better for remote access anyways) so that fighting with GNAT wouldn't keep eating up so much of my time.

But I support the goals of this PR!

Edit: basically, what @tlaurion said.  Bootloaders are incredibly simple when they only need to boot Linux directly from the flash chip.

Edit again:

> Ownerboot is building coreboot specific buildstack by patching older version build stack to conform with newer host buildstack

I maintain that outside of nixpkgs right now mainly to avoid stepping on @felixsinger's toes -- I really appreciate the work he did to get `coreboot-toolchain` packaged into nixpkgs in the first place.

> but I expect this strategy will fail later on when NixOS' buildstack deprecating rules will hit again,

I find that hard to imagine.  Once you drop libgfxinit, the only thing you need in order to bootstrap `coreboot-toolchain` -> `coreboot` is a C compiler.
