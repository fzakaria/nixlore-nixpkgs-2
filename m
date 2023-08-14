From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build with GCC 13 for loongarch64
Date: Mon, 14 Aug 2023 12:04:42 +0000
Message-ID: <239745.c1677196561@nixpkgs.nixlore.dev>
In-Reply-To: <239745@nixpkgs.nixlore.dev>
References: <239745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239745#issuecomment-1677196561
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer to upgrade the stdenv of loongarch64 to GCC 13 instead of specifying the use of gcc13Stdenv when compiling Linux kernels.

Agree.  #245169 creates a designated place for this (and lets you make changes like this via overlays instead of having to edit nixpkgs).

Also, when we bump to gcc14 by default, unless somebody remembers to change (all four of) these, we'll wind up with Loongarch using an *older* gcc than the default, rather than newer.  The `gccXStdenv`s are meant for *holding back to an older version*, not for experimenting with newer versions.  If you have old code that can't use the latest GCC, an even newer version of GCC isn't going to fix that, which is why it's okay to use a fixed version number in that situation.

If there is a strong reason for wanting gcc13 **only** for the kernel but not elsewhere, we should put that change on just one line in one place somewhere (like `.override { stdenv = gcc13Stdenv; }`) guarded by `if lib.versionOlder stdenv.cc.cc.version "13.0"`.
