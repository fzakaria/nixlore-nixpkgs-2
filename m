From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 12:17:02 +0000
Message-ID: <259039.rc1347331961@nixpkgs.nixlore.dev>
In-Reply-To: <259039.rc1346369987@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev> <259039.rc1346369987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#discussion_r1347331961
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
> @@ -16,6 +16,7 @@ stdenv.mkDerivation {
>    dontStrip = debug;
>    installPhase = ''
>      mkdir -p $out/bin
> -    $CC $CFLAGS ${./wrapper.c} -o $out/bin/security-wrapper
> +    cp ${glibcSrc}/sysdeps/generic/unsecvars.h .
> +    $CC $CFLAGS ${./wrapper.c} -I. -o $out/bin/security-wrapper

The wrappers come out to 63432 bytes exactly, both with and without `-Os`.
