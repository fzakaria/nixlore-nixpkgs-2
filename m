From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscriptenStdenv: document .emscriptencache
Date: Fri, 15 Jul 2022 07:13:20 +0000
Message-ID: <181363.rc921880397@nixpkgs.nixlore.dev>
In-Reply-To: <181363.rc921535370@nixpkgs.nixlore.dev>
References: <181363@nixpkgs.nixlore.dev> <181363.rc921535370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181363#discussion_r921880397
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
> @@ -47,6 +47,7 @@ A special requirement of the `pkgs.buildEmscriptenPackage` is the `doCheck = tru
>  
>  * Use `export EMCC_DEBUG=2` from within a emscriptenPackage's `phase` to get more detailed debug output what is going wrong.
>  * ~/.emscripten cache is requiring us to set `HOME=$TMPDIR` in individual phases. This makes compilation slower but also makes it more deterministic.
> +* Additionally, during the `configurePhase` of `emscriptenStdenv`, a local (writable) directory is created at `$(pwd)/.emscriptencache`, and the environment variable `EM_CACHE` is set to that path. If overriding the `configurePhase` for a derivation, this step will need to be included manually as well.

Ah, seeing the code helps a lot. That note mostly describes what the code does at a level of detail which equals the code, which I find problematic. Documentation should describe what the user should do to succeed, and only describe the code as far as necessary to understand why. Also, multiple packages set `EM_CACHE`, so that part is not correct.

I suggest removing the new line and changing the above one (see https://github.com/NixOS/nixpkgs/pull/181363/files/08d63f8b6907b679d473f068efd49e567f8b0858#r921869466).

```suggestion
```

I cannot make suggestions for the other lines. Could you please
- delete l. 39-44
- add an introductory sentence to the bullet list, something to the effect of "building emscripten packages requires some special considerations to be aware of, see `pkgs/top-level/emscripten-packages.nix` for details" (with a permalink to the current master commit)
- make the `doCheck = true` line part of the list instead of a sentence and reword to "`pkgs.buildEmscriptenPackage` sets `doCheck = true` by default, which requires each `emscriptenPackage` to have a `checkPhase`."
