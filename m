From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: deunify clang/gcc handling of `-B` flag
Date: Wed, 12 Apr 2023 15:42:49 +0000
Message-ID: <225846.c1505501092@nixpkgs.nixlore.dev>
In-Reply-To: <225846@nixpkgs.nixlore.dev>
References: <225846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225846#issuecomment-1505501092
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `nixpkgs` uses `-Blib/gcc/${target}/${version}` only to redirect the lookup of `crt*.o` files.

At some point (well after the 23.05 release) I would like to try putting `crt*.o` either in their own output, or else in the `libgcc` output.

They are effectively compiler intrinsics just like `libgcc`... the main difference is that they are always statically linked (there is no `.so` version of them).
