From: "nickdesaulniers" <nickdesaulniers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel cannot be linked with the wrapped lld
Date: Mon, 28 Aug 2023 03:26:25 +0000
Message-ID: <242244.c1694948162@nixpkgs.nixlore.dev>
In-Reply-To: <242244@nixpkgs.nixlore.dev>
References: <242244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242244#issuecomment-1694948162
X-GitHub-Login: nickdesaulniers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting and good find! I wonder if we set `-dynamic-linker /dev/null` in upstream Kbuild (Linux kernel build system) if that would work, or if the wrapper will put `-dynamic-linker` after that (which would take precendence)? Maybe that's the distinction between `extraBefore` vs `extraAfter`?

If it's possible in Kbuild, I wouldn't mind a patch that says something to the effect of:

> NixOS' distribution of ld.lld wraps it to add `-dynamic-linker <path/to/loader/>`. When this is set, linking will fail with error messages like:
>
>     ld.lld: error: section .bsdata file range overlaps with .header
>     .bsdata range is [0x1092, 0x122B]
>     .header range is [0x11EF, 0x126B]
>     ld.lld: error: section .bsdata virtual address range overlaps with .header
>     .bsdata range is [0x92, 0x22B]
>     .header range is [0x1EF, 0x26B]
>     ld.lld: error: section .bsdata load address range overlaps with .header
>     .bsdata range is [0x92, 0x22B]
>     .header range is [0x1EF, 0x26B]
>
> Avoid this by explicitly setting the `-dynamic-linker` to /dev/null to avoid this.

Note: it's not clear to my why setting the path to the dynamic loader explicitly would result in those error messages.
