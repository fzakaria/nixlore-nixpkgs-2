From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release-notes: add autoPatchelfHookWithLibgcc, explain libgcc changes
Date: Wed, 12 Jul 2023 19:40:56 +0000
Message-ID: <232000.c1633106765@nixpkgs.nixlore.dev>
In-Reply-To: <232000@nixpkgs.nixlore.dev>
References: <232000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232000#issuecomment-1633106765
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many situations where `stdenv.cc` doesn't have a `libgcc` output:

- `pkgsStatic`
- cross-compilers to platforms which lack dynamic linkers (`arm-none-eabi`)
- a hypothetical future non-`gcc`-based `stdenv`

> Shouldn't compilation of things that depend on `libgcc` fail in those cases?

Unfortunately no.  This is the big problem with `libgcc`.  The `glibc` developers have decided to `dlopen()` it and *not* build with `-lgcc`, so the dependency is completely invisible to nixpkgs and patchelf.  This is the root cause of all our troubles.  Note that this is very similar to the headaches which led to `/run/opengl-driver` as well as NixOS's reliance on `nscd`.  `dlopen()` simply doesn't align well with Nix's worldview.
