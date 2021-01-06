From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Wed, 06 Jan 2021 18:32:18 +0000
Message-ID: <108598.c755485583@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-755485583
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy-pasted from the other issue. Though I guess @jonringer 's (very interesting) comment should probably also go here.

> The usage of nix would solve all of the dependency issues in [the goals.md](https://github.com/ValveSoftware/steam-runtime/blob/master/doc/goals.md). Even solves very difficult issues like:
> 
> > some games bundle a private copy of libgcc_s.so.1 or libstdc++.so.6, and Mesa graphics drivers also depend on those libraries. If the game's bundled copy is older than the version that the user's Mesa graphics driver requires, the game will crash or otherwise fail to work.
> 
> where nix packages will only reference unique nix-store paths, so can actually load many versions of a library at the same time. It also makes what's on the host's system irrelevant (outside of video drivers and a few exceptions, but scope is mitigated).

Could you elaborate what you mean here? We can't dynamically load two libraries with the same soname/symbols. We have the same problem when people mix nixpkgs versions, where they use OpenGL software from an older nixpkgs revision. `libc` is loaded from the old revision and then dynamic linking Mesa from `/run/opengl-driver` fails due to missing symbols. 

See e.g.:

https://discourse.nixos.org/t/use-old-pinned-version-of-3d-software/9908/6
https://github.com/NixOS/nixpkgs/issues/97311#issuecomment-688350952

(And probably many other issues.)
