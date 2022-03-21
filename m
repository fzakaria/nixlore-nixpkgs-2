From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Mon, 21 Mar 2022 01:08:44 +0000
Message-ID: <161158.rc830704344@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc830671528@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc830671528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r830704344
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -93,6 +93,26 @@ rec {
> [...]
>    } // platforms.fuloong2f_n32;
>  
> +  # MIPS ABI table transcribed from here: https://wiki.debian.org/Multiarch/Tuples
> +
> +  # can execute on 32bit chip
> +  mips-linux-gnu                = { config = "mips-linux-gnu";                } // platforms.gcc_mips32r2_o32;
> +  mipsel-linux-gnu              = { config = "mipsel-linux-gnu";              } // platforms.gcc_mips32r2_o32;
> +  mipsisa32r6-linux-gnu         = { config = "mipsisa32r6-linux-gnu";         } // platforms.gcc_mips32r6_o32;

As an aside, it would be really nice if nixpkgs had a template "here's what you need to fill in to add support for a new platform", all in one file.  Right now it's scattered all over the place in `lib/systems/` (and elsewhere too).  There are a ton of other support fragments (like 8-bit AVR!!!)

Having everything needed to support each new platform in one place for each platform would make it obvious whether things like this are checked in because we were transcribing some table for the benefit of future platforms-to-be-added, or whether full platform support is intended.  In the former case there would be missing entries (attrsets with a `null` or `abort` value, and probably a leftover comment from the template that says `FIXME`).

A nixpkgs "platform" is really just a gnu 5-tuple (cpumode, vendor, kernel, libc, abi).  Everything else (kernel flags, compiler optimization flags, etc) are site-specific customizations which don't affect interoperatbility between different derivations.

I would advise eliminating any distinction between "platform" and "gnu 5-tuple".

Then, for a given product that can be bought (say, a Raspberry Pi), all you need to know is which *kernel* to use.  Kernel configuration is much more complex than just a 5-tuple, and will vary among different devices which belong to the same 5-tuple.  Any given kernel will support some set of one or more 5-tuples (for example, amd64 machines can run i386-linux-gnu userspaces as well as x86_64-linux-musl userspaces), and a nixpkgs kernel expression ought to be able to enumerate (or at least predicate) which 5-tuples it supports.

Once you've picked your hardware and picked your kernel, you pick your platform from those which your chosen kernel supports, then you're done.
