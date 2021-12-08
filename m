From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: 94.0.2 -> 95.0
Date: Wed, 08 Dec 2021 16:29:09 +0000
Message-ID: <149590.rc765026702@nixpkgs.nixlore.dev>
In-Reply-To: <149590.rc764757250@nixpkgs.nixlore.dev>
References: <149590@nixpkgs.nixlore.dev> <149590.rc764757250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149590#discussion_r765026702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -297,6 +292,7 @@ buildStdenv.mkDerivation ({
>    ++ lib.optionals enableDebugSymbols [ "--disable-strip" "--disable-install-strip" ]
>  
>    ++ lib.optional enableOfficialBranding "--enable-official-branding"
> +  ++ lib.optional (lib.versionAtLeast version "95") "--without-wasm-sandboxed-libraries"

I tried updating it and building it using `llvmPackages_13.stdenv` but then  I got 

```
clang-13: error: invalid thread model 'single' in '-mthread-model single' for this target
clang-13: error: invalid thread model 'single' in '-mthread-model single' for this target
clang-13: error: invalid thread model 'single' in '-mthread-model single' for this target
make: *** [Makefile:440: startup_files] Error 1
```
