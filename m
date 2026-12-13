From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cuetools, shntool, uqm: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 19:30:19 +0000
Message-ID: <601511.rc4905815041@nixpkgs.nixlore.dev>
In-Reply-To: <601511.rc4904243030@nixpkgs.nixlore.dev>
References: <601511@nixpkgs.nixlore.dev> <601511.rc4904243030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601511#discussion_r4905815041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uq/uqm/package.nix b/pkgs/by-name/uq/uqm/package.nix
> @@ -108,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
>      sed -i -e '/^#/s/_STRINGS_H/_UQM_STRINGS_H/g' src/uqm/comm/*/strings.h
>      # See https://github.com/NixOS/nixpkgs/pull/93560
>      sed -i -e 's,/tmp/,$TMPDIR/,' build/unix/config_functions
> +    # Host sdl2-config, which is not on PATH with strictDeps
> +    substituteInPlace build/unix/config_proginfo_host \
> +      --replace-fail "sdl2-config" "${lib.getExe' (lib.getDev SDL2) "sdl2-config"}"

Done, SDL2 and libmikmod are in nativeBuildInputs now and the substitution is gone.  Both tools are found, and on x86_64-linux `lib/uqm/uqm` equals master's apart from its own store path.
