From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscriptenStdenv: document .emscriptencache
Date: Mon, 25 Jul 2022 13:48:36 +0000
Message-ID: <181363.rc928906642@nixpkgs.nixlore.dev>
In-Reply-To: <181363.rc928888930@nixpkgs.nixlore.dev>
References: <181363@nixpkgs.nixlore.dev> <181363.rc928888930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181363#discussion_r928906642
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
> @@ -36,17 +36,11 @@ A few things to note:
> [...]
> -
> -A special requirement of the `pkgs.buildEmscriptenPackage` is the `doCheck = true` is a default meaning that each emscriptenPackage requires a `checkPhase` implemented.
> +Building emscripten packages requires some special considerations which developers should be aware of. See [`pkgs/top-level/emscripten-packages.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/emscripten-packages.nix) for details and examples.
>  
> +* `pkgs.buildEmscriptenPackage` sets `docheck = true` by default, which requires that each emscriptenPackage have a `checkPhase`.
>  * Use `export EMCC_DEBUG=2` from within a emscriptenPackage's `phase` to get more detailed debug output what is going wrong.
> -* ~/.emscripten cache is requiring us to set `HOME=$TMPDIR` in individual phases. This makes compilation slower but also makes it more deterministic.
> +* The ``~/.emscripten`` cache requires us to set `HOME=$TMPDIR` in individual phases. This makes compilation slower but also makes it more deterministic. by default the emscripten cache location is set to a new writable `.emscriptencache` directory via the environment variable `EM_CACHE`, because the systemwide default directory is unwritable in the nix store. If overriding the `configurePhase` while creating an emscripten package, this step will need to be included manually  as well.

I should start by acknowledging that I'm still new enough to nixpkgs internals that the distinction between the emscriptenStdenv and buildEmscriptenPackages, as defined by https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/em-modules/generic/default.nix, is a little difficult for me to totally understand. That said, do you mean that there's a way to force those cache settings to happen even if a new `configurePhase` is defined? I assumed that once a user/derivation starts overriding things then it's their responsibility to recreate all the default workarounds, so that nothing else magical is happening behind the scenes once the user has decided to pull back those abstractions.
