From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cuetools, shntool, uqm: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 13:15:36 +0000
Message-ID: <601511.rc4904243030@nixpkgs.nixlore.dev>
In-Reply-To: <601511.patch.a5ce1ae62b1c@nixpkgs.nixlore.dev>
References: <601511@nixpkgs.nixlore.dev> <601511.patch.a5ce1ae62b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601511#discussion_r4904243030
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213131536.NHeDDKqBszqkVKZ0VjEZwIDJcR8VHLZAIf-WQob-gHg@z>

> diff --git a/pkgs/by-name/uq/uqm/package.nix b/pkgs/by-name/uq/uqm/package.nix
> @@ -108,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
>      sed -i -e '/^#/s/_STRINGS_H/_UQM_STRINGS_H/g' src/uqm/comm/*/strings.h
>      # See https://github.com/NixOS/nixpkgs/pull/93560
>      sed -i -e 's,/tmp/,$TMPDIR/,' build/unix/config_functions
> +    # Host sdl2-config, which is not on PATH with strictDeps
> +    substituteInPlace build/unix/config_proginfo_host \
> +      --replace-fail "sdl2-config" "${lib.getExe' (lib.getDev SDL2) "sdl2-config"}"

I'd prefer to add `SDL2` to `nativeBuildInputs` since it's looking up `PATH` and substituting `sdl-config` alone isn't enough. For example with the change we now also get the following:

```
build/unix/build.sh: build/unix/config_proginfo_host: line 253: libmikmod-config: not found
build/unix/build.sh: build/unix/config_proginfo_host: line 254: libmikmod-config: not found
build/unix/build.sh: build/unix/config_proginfo_host: line 255: libmikmod-config: not found
```

Adding `SDL2` and `libmikmod` to `nativeBuildInputs` should bring them in `PATH`.
