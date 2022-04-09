From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-libgpiod: add python3 to nativeBuildInputs; add to PYTHONPATH; resolves #166049
Date: Sat, 09 Apr 2022 15:41:13 +0000
Message-ID: <167867.rc846649581@nixpkgs.nixlore.dev>
In-Reply-To: <167867.rc846635425@nixpkgs.nixlore.dev>
References: <167867@nixpkgs.nixlore.dev> <167867.rc846635425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167867#discussion_r846649581
X-GitHub-Login: cyber-murmel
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

I updated the PR. `python3Packages.gpiod` now is more like `python3Packages.sigrok`
