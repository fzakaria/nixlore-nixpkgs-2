From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/stdenv/cross-compilation.chapter.md: explain tuples
Date: Wed, 06 Jul 2022 00:13:25 +0000
Message-ID: <180030.rc914297594@nixpkgs.nixlore.dev>
In-Reply-To: <180030.rc912537490@nixpkgs.nixlore.dev>
References: <180030@nixpkgs.nixlore.dev> <180030.rc912537490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180030#discussion_r914297594
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -44,7 +44,14 @@ The exact schema these fields follow is a bit ill-defined due to a long and conv
>  
>  `config`
>  
> -: This is a 3- or 4- component shorthand for the platform. Examples of this would be `x86_64-unknown-linux-gnu` and `aarch64-apple-darwin14`. This is a standard format called the "LLVM target triple", as they are pioneered by LLVM. In the 4-part form, this corresponds to `[cpu]-[vendor]-[os]-[abi]`. This format is strictly more informative than the "Nix host double", as the previous format could analogously be termed. This needs a better name than `config`!
> +: This is a 3-, 4-, or 5- component shorthand for the platform.  Examples of this would be `x86_64-unknown-linux-gnux32`, `aarch64-apple-darwin14`, and `mips64el-unknown-linux-muslabin32`.  This is a standard format called the "[multiarch tuple](https://wiki.debian.org/Multiarch/Tuples)", as [pioneered by autoconf](https://www.gnu.org/software/autoconf/manual/autoconf-2.65/html_node/System-Type.html#System-Type), [disambiguated to create multiarch](https://wiki.debian.org/Multiarch/Tuples#Used_solution), and adopted by LLVM.  In the 5-part form, this corresponds to `[cpu]-[vendor]-[os]-[libc][abi]`; note that there is no hyphen separating the `[libc]` field from the `[abi]` field. This format is strictly more informative than the "Nix host double", as the previous format could analogously be termed.  This needs a better name than `config`!

> As you can see, nixpkgs does not consider these ABIs the same:

That is an egregious nixpkgs bug which really should be fixed.

`n32` [is an ABI](http://math-atlas.sourceforge.net/devel/assembly/007-2816-005.pdf) and so [is `x32`](https://en.wikipedia.org/wiki/X32_ABI); `gnuabin32`, `muslabin32`, `gnuabix32`, and `muslabix32` are not ABIs.

> `musl` “ABI”).

Musl isn't an ABI... they maintain a [list of ABIs they support](https://wiki.musl-libc.org/supported-platforms.html) and [links to what they use as the definition for each ABI](https://wiki.musl-libc.org/abi-manuals.html).

ABIs exist even when there is no libc around:

* A statically-linked `no_std` rust binary will have no libc involved at all (neither "musl" nor "gnu" nor anything else), yet it still has to pick an ABI if it wants to make system calls into the kernel.
* When enabling seccomp (for example [for the nix sandbox](https://github.com/NixOS/nix/pull/6456)) a process needs to declare what ABIs it will use, in order to enable system call filtering.  This is totally independent of libc choice.
* `file` can easily detect the ABI of a statically-linked ELF binary (it's part of the magic bytes), but not which libc (if any) it includes


> (the third component for autoconf can either be `os` or `kernel-system` which is much vaguer (e.g. `linux-musl`)).

As far as I can tell autoconf considers any part matching the regex `e?abi[^-]*$` to be a comment field.  As I mentioned elsewhere, `arm-unknown-linux-eabicrazypants` is a valid autoconf-name.



> > I think is slightly bonkers to call a four-component thing a "triple".
> 
> Yes, but I'm not sure about a good alternative that is also in use

[canonical](https://gist.github.com/sternenseemann/a00d91b8e58cca3e18792771483b4c25?permalink_comment_id=4222421#gistcomment-4222421)?
