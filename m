From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Wed, 06 Jan 2021 20:40:29 +0000
Message-ID: <108598.c755660530@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-755660530
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert when it comes to glibc, so I'm likely to be wrong in some regards.

Anyway, @danieldk, to reply to https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-755402635
> Could you elaborate what you mean here? We can't dynamically load two libraries with the same soname/symbols. 


Yes, you're correct. But if steam used nix to package the games, then some of their linking behavior could be better controlled at build time, and reliance on impure behavior would be restricted to graphics drivers and runtime depenencies (commands, etc). My comment was more in regards to "some games bundle a private copy of libgcc_s.so.1 or libstdc++.so.6", in which the vendored libraries will become store paths, and the correct linking can be fixed with `patchelf`.

> libc is loaded from the old revision and then dynamic linking Mesa from /run/opengl-driver fails due to missing symbols.


For NixOS, maybe we should build the graphics libraries with older versions of glibc, to increase compatibility with other binaries. Not ideal, or maybe allow for people to opt-in to an older version being used to build their drivers.

https://github.com/Mic92/nix-ld could also help remedy this maybe?

Windows bends-over backwards to ensure abi compatibility, and it does make it a lot easier to distribute binaries. Linus mentioned this as a major painpoint of linux as well (along with library availability not being guaranteed, thus making package managers almost mandatory).
