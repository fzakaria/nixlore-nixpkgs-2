From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "river: refactor"
Date: Sun, 02 May 2021 17:55:44 +0000
Message-ID: <121405.c830846430@nixpkgs.nixlore.dev>
In-Reply-To: <121405@nixpkgs.nixlore.dev>
References: <121405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121405#issuecomment-830846430
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be long...

> Derivation was built twice because of zig build in preBuild phase

That was my fault.

I just followed the [AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=river-git) script here. It repeats the command adding the 'install' argument in the second invocation. 

It looks like the same principle of calling `make && make install` from classic projects. Following the idea that `make` does not rebuild targets already built, it appeared that Zig would do the same, not rebuilding already built targets.

Also, it looked strange conflating the build and install phases in a single one. This way, the AUR script looks plausible. 

But I should have looked the build logs. Indeed it rebuilds the whole tree. My fault, my maximum fault.

On the other hand, there is another way to make the expression more nixy: use `phases = [ "unpackPhase" "installPhase" ];`.

> Run hooks in prebuild gives me segfault locally (tested on NixOS and kiss linux with nix)

Hook on a prebuild? `preBuild` is a hook. I suppose you meant to say using `runHook` is creating segfaults; this is unexpected at least. Maybe a bug on nixpkgs or something?

On the other hand,, adding runHook is mandatory - look at the @r-rmcgibbo suggestion above.
