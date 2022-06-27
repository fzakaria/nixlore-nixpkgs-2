From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Mon, 27 Jun 2022 18:42:29 +0000
Message-ID: <144747.c1167741914@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1167741914
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to make a more minimal example like this:
[...]
> and building with `nix-build ./replaceStdenv.nix -A zlib`, but that just works fine (no infinite recursion). Same with gcc6Stdenv, clang6Stdenv.

All of those tests (even with ccacheStdenv) are too minimal and don't trigger the infinite recursion as they don't modify the `glibc` package.

> I'm assuming that you can resolve the infinite recursion inside your own built stdenv rather than have to rely on the changes you made. But I might be totally off here.

If you could find a way to do it with my reproducer, I would be happy to study your solution :hugs:
