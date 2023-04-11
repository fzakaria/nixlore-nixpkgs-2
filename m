From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 11 Apr 2023 15:56:47 +0000
Message-ID: <209870.c1503667568@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1503667568
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @alyssais @trofi @misuzu I am back online and investigating these reports.

Please make sure you have tested your issue with #225220, it is an important fix.  Also please let me know at what commit the issue occurred and the exact build command to reproduce it from an `x86_64-linux`, `aarch64-linux`, or `powerpc64le-linux` builder.

> Another regression: `llvmPackages_13.compiler-rt-libc`. #225220 does not fix it.

Thank you for trying #225220!  I will work on your report first.


> Proposed `armv7l-linux` fix (`include-fixed/bits/statx.h` removal) as #225595

> Looks like this change broke xz on native armv7l-linux:

> Also same-looking issue in `llvmPackages_rocm` but not in other llvmPackages versions that we build. (I just confirmed that the PR doesn't fix it and reverting glibc upgrade doesn't fix it. It sounds possible that this PR triggered them.) Build links:
> https://hydra.nixos.org/build/214886749
> https://hydra.nixos.org/build/215014044

This is exactly the kind of error that #225220 fixes.  Have you tried it?
