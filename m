From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emscripten tries to write to /nix/store
Date: Wed, 29 Sep 2021 17:29:08 +0000
Message-ID: <139943.c930385421@nixpkgs.nixlore.dev>
In-Reply-To: <139943@nixpkgs.nixlore.dev>
References: <139943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139943#issuecomment-930385421
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emscripten's compilation model clashes a bit with nix.  For obvious reasons, emscripten requires wasm-compiled libc and libc++ libraries.  Vanilla emscripten compiles these libraries on demand when they are first needed (this is called caching, and the compiled library is stored in the cache directory).

In nix, this approach is very unsatisfactory because it means that emscripten would recompile libc again from scratch in every derivation that uses emscripten (because using an outside cache would of course make the derivation nonreproducible).  Therefore we are creating a read-only cache during the emscripten build that contains "all possible" pre-compiled versions of libc and libc++ (there are different builds depending on whether you exceptions enabled or not, etc.).

Sometimes we are missing one such combination, maybe this is the case here.
