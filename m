From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailsend-go: init at 1.0.10
Date: Fri, 19 Jan 2024 23:17:25 +0000
Message-ID: <252383.c1901280086@nixpkgs.nixlore.dev>
In-Reply-To: <252383@nixpkgs.nixlore.dev>
References: <252383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252383#issuecomment-1901280086
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 252383` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mailsend-go

- [ ] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- [X] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [X] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [X] patches that are remotely available are fetched rather than vendored

# Possible improvements

## Package does not follow `pkgs/by-name` convention

Packages should now be added to `pkgs/by-name` as is specified in its
[README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#name-based-package-directories).
By doing so, the addition to `top-level/all-packages.nix` should be removed.

## Meta attribute `mainProgram` (**OPTIONAL**)

The `meta` attribute `mainProgram` may be set to `mailsend-go`, the only
provided binary of the package.

## Removal of meta attribute `platforms` (**OPTIONAL**)

When using `buildGoModule`, `platforms` is already
[set](https://github.com/NixOS/nixpkgs/blob/2521f0b588072e239b467bae94471db1a83b5e10/pkgs/build-support/go/module.nix#L297)
to the ones on which `Go` is supported.
