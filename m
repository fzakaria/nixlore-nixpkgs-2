From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Tue, 04 Oct 2022 08:26:29 +0000
Message-ID: <189582.c1266580403@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1266580403
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think disabling tests is probably the best the option here.

I was messing around with this, and we actually can do `installCheckPhase` if we want, simply by replace the `rm -fr` trick with a `mv` instead, and restoring it in `postFixup`. The build directory just needs to not exist during the patchelf setup hook, so that it sees the missing paths and removes them from rpath.

But I ran into more issues. One is that a shebang `#!/.../bin/lua` doesn't work for us, because our `lua` is a shell script wrapper, and Darwin requires that a shebang point to an actual binary. Mysteriously, this only fails inside the `nix-build` / `nix-shell` environment, but otherwise just works? I'm not sure what actually implements shebang logic in Darwin to understand why there is a difference.

The other issue I got is that (even without any manual patching of the install path) `make check` still goes into an infinite loop. Maybe that has to do with some of the automatic patching we do in setup hooks? But I believe those don't touch the build directory.

In any case, neither of these issues is a problem if we disable tests.

It's worth noting that the CMake solution to this (I believe) is to build with install name `@rpath/libsomething.dylib`, then fill rpath with both install and build paths. The build rpath can later be removed, but this keeps things working pre-install. I just don't think that's something autotools supports?
