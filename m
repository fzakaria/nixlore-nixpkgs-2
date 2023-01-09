From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Mon, 09 Jan 2023 12:14:47 +0000
Message-ID: <207135.c1375539576@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1375539576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a once-a-decade type of change.
> 
> I don't think there is any restraint upstream from adding new support helpers there.

Certainly not!  And had no problems with `gcc9`, which is the release that added the The ARM8.1 helpers to `libgcc`.

The problems weren't caused by new symbols appearing in libgcc.  [More details here](https://reviews.llvm.org/D93585#2465024) on gcc10 *defaulting* to `-moutline-atomics`, which did.

> These are to support `std::bfloat16_t` for example.

[`-mfp16-format`] is [off by default](https://gcc.gnu.org/onlinedocs/gcc/Half-Precision.html).

In any event, we should absolutely fix the hideous hackery we're doing with `libgcc_s`.  It's awful, it needs to go:

- https://github.com/NixOS/nixpkgs/pull/209870
