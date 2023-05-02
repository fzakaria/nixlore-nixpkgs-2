From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-nightly (darwin)
Date: Tue, 02 May 2023 21:22:43 +0000
Message-ID: <229275.c1532170741@nixpkgs.nixlore.dev>
In-Reply-To: <229275@nixpkgs.nixlore.dev>
References: <229275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229275#issuecomment-1532170741
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made an attempt at patching it, but it looks like `buildLuarocksPackage` ignores the makefile and uses luarocks (i.e. the build instructions in the rockspec instead). And I can't figure out how to make the lua headers visible to gcc...

I'm going to give up on it for now. Here are my attemts so far in case someone wants to pick it up again: 

* [overlay](https://github.com/mrcjkb/lpeg/blob/liblpeg/nix/overlay.nix)
* [makefile](https://github.com/mrcjkb/lpeg/blob/liblpeg/makefile)

I would say let the darwin build of neovim-nightly rot if nobody complains about it.
It's still possible to install with homebrew.
