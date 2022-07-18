From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscriptenStdenv: document .emscriptencache
Date: Mon, 18 Jul 2022 17:58:08 +0000
Message-ID: <181363.rc923666924@nixpkgs.nixlore.dev>
In-Reply-To: <181363.rc921535370@nixpkgs.nixlore.dev>
References: <181363@nixpkgs.nixlore.dev> <181363.rc921535370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181363#discussion_r923666924
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
> @@ -47,6 +47,7 @@ A special requirement of the `pkgs.buildEmscriptenPackage` is the `doCheck = tru
>  
>  * Use `export EMCC_DEBUG=2` from within a emscriptenPackage's `phase` to get more detailed debug output what is going wrong.
>  * ~/.emscripten cache is requiring us to set `HOME=$TMPDIR` in individual phases. This makes compilation slower but also makes it more deterministic.
> +* Additionally, during the `configurePhase` of `emscriptenStdenv`, a local (writable) directory is created at `$(pwd)/.emscriptencache`, and the environment variable `EM_CACHE` is set to that path. If overriding the `configurePhase` for a derivation, this step will need to be included manually as well.

Updated with latest force push @fricklerhandwerk. Let me know if it makes more sense now!
