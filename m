From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: buildBunModule
Date: Sun, 08 Sep 2024 22:20:51 +0000
Message-ID: <255890.c2336843648@nixpkgs.nixlore.dev>
In-Reply-To: <255890@nixpkgs.nixlore.dev>
References: <255890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255890#issuecomment-2336843648
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for the already done work, I wanted to share some of my experience while packaging a static [Astro](https://astro.build/) site built with bun via nix. Here is the snippet that I ended up with
> 
> 
> 
> ```nix
> 
> {
> 
>   lib,
> 
>   flake-root,
> 
>   gitignoreSource,
> 
>   stdenv,
> 
>   bun,
> 
>   nodejs-slim_latest,
> 
> }:
> 
> let
> 
>   src = gitignoreSource flake-root;
> 
> 
> 
>   packageJson = lib.importJSON "${src}/package.json";
> 
>   version = packageJson.version;
> 
>   pname = packageJson.name;
> 
> 
> 
>   node_modules = stdenv.mkDerivation {
> 
>     pname = "${pname}_node-modules";
> 
>     inherit src version;
> 
> 
> 
>     nativeBuildInputs = [ bun ];
> 
>     buildInputs = [ nodejs-slim_latest ];
> 
> 
> 
>     dontConfigure = true;
> 
>     dontFixup = true; # patchShebangs produces illegal path references in FODs
> 
> 
> 
>     buildPhase = ''
> 
>       runHook preBuild
> 
> 
> 
>       export HOME=$TMPDIR
> 
> 
> 
>       bun install --no-progress --frozen-lockfile
> 
>       bun pm trust --all
> 
> 
> 
>       runHook postBuild
> 
>     '';
> 
> 
> 
>     installPhase = ''
> 
>       runHook preInstall
> 
> 
> 
>       mkdir -p $out/node_modules
> 
>       mv node_modules $out/
> 
> 
> 
>       runHook postInstall
> 
>     '';
> 
> 
> 
>     outputHash = if stdenv.isLinux then "sha256-FeMcqojV6pQiQm9ovARrNxwi3ZcLq/WwvfBzVdr8ktY=" else "";
> 
>     outputHashAlgo = "sha256";
> 
>     outputHashMode = "recursive";
> 
>   };
> 
> in
> 
> stdenv.mkDerivation {
> 
>   inherit pname version src;
> 
> 
> 
>   nativeBuildInputs = [
> 
>     node_modules
> 
>     nodejs-slim_latest
> 
>     bun
> 
>   ];
> 
> 
> 
>   configurePhase = ''
> 
>     runHook preConfigure
> 
> 
> 
>     cp -a ${node_modules}/node_modules ./node_modules
> 
>     chmod -R u+rw node_modules
> 
>     chmod -R u+x node_modules/.bin
> 
>     patchShebangs node_modules
> 
> 
> 
>     export HOME=$TMPDIR
> 
>     export PATH="$PWD/node_modules/.bin:$PATH"
> 
> 
> 
>     bun astro telemetry disable
> 
> 
> 
>     runHook postConfigure
> 
>   '';
> 
> 
> 
>   buildPhase = ''
> 
>     runHook preBuild
> 
> 
> 
>     bun build-prod
> 
> 
> 
>     runHook postBuild
> 
>   '';
> 
> 
> 
>   installPhase = ''
> 
>     runHook preInstall
> 
> 
> 
>     mkdir -p $out/var/www
> 
>     mv ./dist/* $out/var/www
> 
> 
> 
>     runHook postInstall
> 
>   '';
> 
> }
> 
> ```
> 
> 
> 
> And some **notes/issues** that I faced
> 
> 
> 
> - FODs seem to be a great idea for packaging `node_modules`, however, running `patchShebangs` produced `error: illegal path references in fixed-output derivation` and since without the patched shebangs the build didn't work I was forced to **copy** (instead of symlinking it as per usual) the `node_modules` derivation and modify permissions + shebangs afterwards. This feels a bit suboptimal and partly defeats the purpose of FODs in the first place.
> 
> - Both astro/vite use cache directories inside `node_modules` (specifically `node_modules/.astro` and `node_modules/.vite`) during the build, which means that the `node_modules` directory needs to be writeable as well. Afaik there are no environment variables or flags to override this behaviour, the only thing you can do is to set `cacheDir = 'some-other-dir';` from `astro.config.mjs` and `vite.config.ts` which won't be guaranteed for most projects (since the default is within `node_modules` as I stated earlier)
> 
> - I am not entirely sure why but I had a lot of issues running the `astro` executable. `bun ./node_modules/.bin/astro ...`, `bunx astro` and `bun x astro` didn't work at all. I played around with `$PATH` and `$NODE_PATH` and ended up with the combination above + the `bun astro ...` command format + modifying the `node_modules/.bin` folder permissions, however, I am not going to pretend that I really understand why it didn't work to begin with.
> 
> - bun (and iirc yarn, npm, and others) writes some cache related stuff to `$HOME`, so it might be a good idea to set `HOME=$TMPDIR`

?
