From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.cctools: use clang for as on aarch64-darwin
Date: Sat, 06 Mar 2021 00:10:20 +0000
Message-ID: <115167.rc588793046@nixpkgs.nixlore.dev>
In-Reply-To: <115167.rc588788808@nixpkgs.nixlore.dev>
References: <115167@nixpkgs.nixlore.dev> <115167.rc588788808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115167#discussion_r588793046
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
> @@ -48,7 +48,14 @@ stdenv.mkDerivation {
>    # TODO(@Ericson2314): Always pass "--target" and always targetPrefix.
>    configurePlatforms = [ "build" "host" ]
>      ++ lib.optional (stdenv.targetPlatform != stdenv.hostPlatform) "target";
> -  configureFlags = [ "--disable-clang-as" ]
> +  configureFlags = [ ]
> +    # On aarch64-darwin we must use clang, because "as" from cctools just doesn't
> +    # handle the arch. Proxying calls to clang produces quite a bit of warnings,
> +    # and eventually it wolyld be nice to switch to the following alias for "as":

Good catch, amended.
