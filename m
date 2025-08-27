From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: discourage setting `phases`, document/encourage runHook instead.
Date: Wed, 27 Aug 2025 11:46:40 +0000
Message-ID: <159337.rc2303688483@nixpkgs.nixlore.dev>
In-Reply-To: <159337.patch.02a8d5984cf5@nixpkgs.nixlore.dev>
References: <159337@nixpkgs.nixlore.dev> <159337.patch.02a8d5984cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159337#discussion_r2303688483
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -325,6 +325,8 @@ This generic command invokes a number of *phases*. Package builds are split into
>  
>  Each phase can be overridden in its entirety either by setting the environment variable `namePhase` to a string containing some shell commands to be executed, or by redefining the shell function `namePhase`. The former is convenient to override a phase from the derivation, while the latter is convenient from a build script. However, typically one only wants to *add* some commands to a phase, e.g. by defining `postInstall` or `preFixup`, as skipping some of the default actions may have unexpected consequences. The default script for each phase is defined in the file `pkgs/stdenv/generic/setup.sh`.
>  
> +When overriding a phase, for example `installPhase`, it is important to start with `runHook preInstall` and end it with `runHook postInstall`, otherwise `preInstall` and `postInstall` will not be run. Even if you don't use them directly, it is good practice to do so anyways for downstream users who would want to add a `postInstall` by overriding your derivation.

Just stumbled on this again while reviewing a new package and wondered why one would add the whole `runHook pre*/post*` dance, eventually ending up here.

The reasons described here look a little bit far fetched to me, since eg. if you want to do a downstream override of a package you most likely won't do `.overrideAttrs (drv: { postInstall = ...; })` anyway but rather something like `.overrideAttrs (drv: { postInstall = drv.postInstall or "" + ...; })`, which then isn't so different than `.overrideAttrs (drv: { installPhase = drv.installPhase or "" + ...; })`.

Since that Matrix discussion doesn't seem to be public, I'd like to know what was the *initial* motivation for doing this, as in: What was the reason that motivated you to add this to the documentation?

The only other reason that I could think of would be some generic wrapper like `addPostInstall somedrv "foo bar"`, but then again, the generic wrapper could check if the `installPhase` is overridden and append it to `installPhase`, otherwise append it to `postInstall`.
