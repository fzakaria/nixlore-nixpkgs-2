From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sun, 16 Aug 2020 10:43:50 +0000
Message-ID: <95569.c674510527@nixpkgs.nixlore.dev>
In-Reply-To: <95569@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#issuecomment-674510527
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nim part is the actual wrapper code. It could have been C, but I find Nim much easier to work with. It's also lightweight and fast so no issue regarding bootstrapping. Closure size is slightly larger than just the C compiler, but the difference is small (36 MB).

The Python part invokes the compilation of the binary wrapper. Some code needs to invoke the compiler, and that's done there now. It also checks the instruction. 

The Python part also offers the `makeWrapper` program which aims to be compatible with the non-binary wrapper creation shell function `makeWrapper`. Next step is to introduce another executable that takes a JSON instruction for a *set* of wrappers to be created, the idea here being that hooks have created that JSON instruction. 

> So I understand that makeBinaryWrapper is a shell command that should be accessible just like makeWrapper and wrapProgram. If so, the whole design looks too complicated to me, at least for the purpose of declarative wrappers' current POC design (#85103).

This is about creating the actual wrappers, not on how we from a derivation, instruct how they should be created. This is solely to get a binary wrapper built. Declarative wrappers is a separate part that is further on top, which eventually leads to the JSON instruction describing all wrappers to be build.

> What I imagine as a binary wrapper creator, is a Nix builder that writes during build a super dumb C program with env vars given by a Nix. Super roughly:

In any derivation you will have typically more than one wrapper that needs to be created. Each of these wrappers may need a different instruction.
