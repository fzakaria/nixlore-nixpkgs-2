From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Sun, 10 Sep 2023 12:08:57 +0000
Message-ID: <248777.c1712797123@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1712797123
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have two worlds:
>
>    Nix-built binaries: correct-by-construction, they have all their RUNPATH set properly.
> ...

...have their runpath set properly, unless they use OpenGL or CUDA. There's at least one in-between world: "Nix-built in not-a-NixOS runtime"

I think `nix-ld` is an absolutely wonderful approach to solve "FHS-on-NixOS" (definitely preferable to fhs user namespaces): it's a decent UX, and it only affects applications that actually expect an FHS environment. However, OpenGL/CUDA/etc programs built by Nix aren't quite "correct" or "cross-platform" today. They are usable outside NixOS with the help of [extra tools](https://github.com/numtide/nix-gl-host), but if we wanted to actually support FHS environments, we'd have to patch `ld.so` more?

P.S. I'm still unfamiliar with https://github.com/NixOS/nixpkgs/pull/207893 and with how far it's progressed

P.P.S. @amjoseph-nixpkgs what is your opinion about `nix-ld`? It does, in principle, expose a new variable...
