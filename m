From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: detect libc location at runtime
Date: Mon, 08 Aug 2022 14:29:30 +0000
Message-ID: <181431.c1208206192@nixpkgs.nixlore.dev>
In-Reply-To: <181431@nixpkgs.nixlore.dev>
References: <181431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181431#issuecomment-1208206192
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caveat: I have very little understanding of how darwin packaging works.

Do I understand it correctly you are planning to use `cmake` (and a bucnh of other packages) built against one libc to build a few select packages against another libc? Is it typical on darwin to do such a thing? Or do people usually build the whole world with one SDK?

> darwin.apple_sdk_11_0.callPackage ./my-package { }

What does it do? Does it only substitute `stdenv` (and a few `darwin`-specific packages) just for this package? Or does it apply the same for all it's dependencies? I suspect it's the former and `cmake` is only the first example of the breakage. AFAUY ideally you somehow need it to be propagated to all the packages who care. `glibc/musl` or `libstdc/libc++` (to pick an extreme) do it via `pkgs/pksMusl` or `pkgs/pkgsLLVM` to ensure consistent environment.

Would something like that work for darwin?
