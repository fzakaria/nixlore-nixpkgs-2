From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sord: unstable-2021-01-12 -> 0.16.14
Date: Wed, 12 Oct 2022 10:56:23 +0000
Message-ID: <194796.c1275973919@nixpkgs.nixlore.dev>
In-Reply-To: <194796@nixpkgs.nixlore.dev>
References: <194796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194796#issuecomment-1275973919
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with this commit picked onto `master`.

`pkgsCross.aarch64-multiplatform.sord` builds for me.  I tried to build all reverse dependencies (on x86_64-linux), and there's a single regression:
- [x] `muse` fails
  ```
  In file included from /build/source/muse3/libs/plugin/plugin_cache_writer.cpp:100:
  /nix/store/x88gdkfb7q91lwii22yjznhjfxapwby2-sord-0.16.14/include/sord-0/sord/sord.h:11:10: fatal error: serd/serd.h: No such file or directory
   11 | #include "serd/serd.h"
      |          ^~~~~~~~~~~~~

  ```
