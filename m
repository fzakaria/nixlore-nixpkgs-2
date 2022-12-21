From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Wed, 21 Dec 2022 02:56:40 +0000
Message-ID: <207061.c1360786436@nixpkgs.nixlore.dev>
In-Reply-To: <207061@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#issuecomment-1360786436
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After looking around some more, I stumbled across @fzakaria'a [nix-harden-needed](https://github.com/fzakaria/nix-harden-needed), which may be a better choice over Guix's solution (per the README, they want to integrate it into Nixpkgs).
> 
> (Farid: hi, figured I'd loop you in here, considering you have interest in this problem :)

Hi Winter!

Thank you for pinging me.
This is something I would love to solve at nixpkgs level -- I've just been intimated doing the solution although I've audited the code and have a good sense of what to do.

My hot-take:
1 - we can take https://github.com/fzakaria/shrinkwrap and rewrite it in C (it's using LIEF C-library) so the closure is very small and we can include it in the bootstrap binary.
     With shrinkwrap we can take a much simpler "patchelf" style approach and fixup the binaries.
2 - overtime do harden-needed approach to make it more "robust"
3 - I really want to investigate using $ORIGIN in the path so that the binaries are relocatable for any nix-store path.
(This is something Spack package manager accomplishes already)
(We actually need to upstream $ORIGIN support for PT_INTERP)


Edit: This is a great PR btw -- very concise if it works. Only unfortunate thing is patching but maybe you can upstream something to make it configurable based on an ELF file section.

It has the added benefit of supporting LD_LIBRARY_PATH which the other options don't (maybe though that's a feature?)
