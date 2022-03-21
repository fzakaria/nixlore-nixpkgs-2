From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Mon, 21 Mar 2022 00:59:06 +0000
Message-ID: <161158.rc830702923@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc830671485@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc830671485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r830702923
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -93,6 +93,26 @@ rec {
>      config = "mipsel-unknown-linux-gnu";
>    } // platforms.fuloong2f_n32;
>  
> +  # MIPS ABI table transcribed from here: https://wiki.debian.org/Multiarch/Tuples
> +
> +  # can execute on 32bit chip
> +  mips-linux-gnu                = { config = "mips-linux-gnu";                } // platforms.gcc_mips32r2_o32;

These are not yet supported, nor are they expected to evaluate.  From [the commit message](https://github.com/NixOS/nixpkgs/pull/161158/commits/12371a51e647a00b90fe250837f056642125c095),

```
MIPS has a large space of {architecture,abi,endianness}; this commit
adds all of them to lib/systems/platforms.nix so we can be done with
it.
```

As the one-line comment at the top of the block you quoted says, it is just a transcription of the table which enumerates all the possible {cpumode,kernel,libc,abi} combinations, since mips has a lot of them -- probably more than any other architecture.  I transcribed the table to (a) discourage future platform support from cooking up custom nonstandard platform names and (b) show people that no, there isn't an infinite neverending list of combinations; there is a limit to how many of these we will ever care about.

Right now only mips64el-linux-{gnu,musl}abi64 works 100% (after all my PRs get merged).  Support for gnuabin32 is very close; as soon as `boost-context` adds support for it we will have that too.

>  https://hercules-ci.com/github/nix-community/cross-toolchains.nix/jobs/76

> It seems that you've disabled JavaScript on this page. The Hercules CI dashboard needs that though.

:stuck_out_tongue_closed_eyes:
