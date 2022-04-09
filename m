From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-libgpiod: add python3 to nativeBuildInputs; add to PYTHONPATH; resolves #166049
Date: Sat, 09 Apr 2022 14:08:04 +0000
Message-ID: <167867.rc846635425@nixpkgs.nixlore.dev>
In-Reply-To: <167867.patch.6b8ee0b825f8@nixpkgs.nixlore.dev>
References: <167867@nixpkgs.nixlore.dev> <167867.patch.6b8ee0b825f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167867#discussion_r846635425
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
> @@ -22,14 +22,19 @@ stdenv.mkDerivation rec {
> [...]
>  
>    configureFlags = [
>      "--enable-tools=${if enable-tools then "yes" else "no"}"
>      "--enable-bindings-cxx"
>      "--prefix=${placeholder "out"}"
>    ] ++ lib.optional enablePython "--enable-bindings-python";
>  
> +  postInstall = lib.optional enablePython ''

This should actually be done in the hook.
