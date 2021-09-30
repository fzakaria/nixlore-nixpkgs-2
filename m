From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emscripten tries to write to /nix/store
Date: Thu, 30 Sep 2021 03:49:47 +0000
Message-ID: <139943.c930756876@nixpkgs.nixlore.dev>
In-Reply-To: <139943@nixpkgs.nixlore.dev>
References: <139943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139943#issuecomment-930756876
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, doesn't emscripten also cache all libraries that the compiled sources link against?

To the best of my knowledge, no, it doesn't.  It only caches libc and libc++.  You are responsible to provide other libraries (like you would with libfoo.so for a native target).

> Could this behavior perhaps be implemented into the package so that using emscripten in private projects does not fail with cryptic error messages?

This is an interesting idea.  Maybe we should just add a line [here](https://github.com/emscripten-core/emscripten/blob/3e812a25e885e71b54b2ada0bc175aea0e08466e/tools/cache.py#L142) to check if there is a precompiled file available.  (That is, first try the emscripten package and then fall back to the emscripten cache in the home directory.)
