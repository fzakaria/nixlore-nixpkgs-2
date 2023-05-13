From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13, gccgo13, gfortran13, gnat13: init at 13.1.0
Date: Sat, 13 May 2023 14:18:00 +0000
Message-ID: <228388.c1546663348@nixpkgs.nixlore.dev>
In-Reply-To: <228388@nixpkgs.nixlore.dev>
References: <228388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228388#issuecomment-1546663348
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a small chance of looking at

> In file included from ../../../gcc-13.1.0/libgcc/soft-fp/truncdfbf2.c:30:
> ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
>    62 | typedef float BFtype __attribute__ ((mode (BF)));

I think it happens because we use `gcc-12`'s `gcc` to build `gcc-13`'s `libgcc` (which relies on new types present in `gcc-13`). The problem is not specific to `gcc-13`, thus this PR should be fine as is.

To fix cross-builds we should not disable bootstrapping for this case (or should enforce identical compiler version in `$CC`).
