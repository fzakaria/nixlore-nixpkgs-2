From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL for emscripten: emscriptenPackages.SDL2
Date: Wed, 13 Oct 2021 08:03:40 +0000
Message-ID: <141246.c942036245@nixpkgs.nixlore.dev>
In-Reply-To: <141246@nixpkgs.nixlore.dev>
References: <141246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141246#issuecomment-942036245
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL2 is one of the main libraries supported by Emscripten. It is the go-to way to draw to the screen and make sounds when using Emscripten.

Emscripten is strange, compared to usual C++ compilers, in that when it does not have a library installed locally in it's cache, it just goes ahead and downloads it from the internet and build it. This can be convenient at times, but goes against the Nix model of hermeticity. Instead, in Nixpkgs you have the `emscriptenPackages` group of derivations that allow you to provide these libraries as `buildInputs` directly so that `emscripten` does not try to download them from the internet.

However, SDL2 is missing there.
