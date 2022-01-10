From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Mon, 10 Jan 2022 00:42:49 +0000
Message-ID: <140774.c1008460436@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1008460436
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary:
- cabal provides a rather bad `Paths_` module; which hardcodes paths at *build time*.
- We rely on dead code elimination, to strip unused path symbols from binaries.
- On darwin, when using GHC's LLVM backend, dead code elimination is disabled, and thus we end up with unstripped binaries, that still contain those references.
- A lot of packages use the `Paths_` module for `Version` info, which they could equally well just get from the `cabal_macros.h` file.
- Building wrapper scripts with *all* path data is equally bad.

What we really want:
- if you need a certain `Path` feature from cabal, you'd have to explicitly declare that. But even better, there should be no `Paths_` module to begin with.
- If an application needs to reach for a `data` directory, there should be a library that tries to locate that library relative to the executable on platforms that support this (e.g. in the build tree structure that cabal produces). This should be overridable with an evn var; if the application needs a path value (and a poor mans hack to get this info is to grep the source code for the relevant get*Dir function) during install, a wrapper script is produces that contains that path (or one specified during the configure phase, which I believe cabal already supports) as an env var.

Anyway, I'll leave it at that, but maybe that's helpful for someone reading just the end(?) of this thread.
