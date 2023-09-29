From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speexdsp: fix crashes with easyeffects
Date: Fri, 29 Sep 2023 10:15:49 +0000
Message-ID: <257996.rc1341178072@nixpkgs.nixlore.dev>
In-Reply-To: <257996.patch.7c139daa0756@nixpkgs.nixlore.dev>
References: <257996@nixpkgs.nixlore.dev> <257996.patch.7c139daa0756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257996#discussion_r1341178072
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speexdsp/default.nix b/pkgs/development/libraries/speexdsp/default.nix
> @@ -1,25 +1,21 @@
> [...]
> 
>    outputs = [ "out" "dev" "doc" ];
> 
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ fftw ];
> 
> -  configureFlags = [
> -    "--with-fft=gpl-fftw3"

Maybe we should add a flag to this package instead, like `withFftw3`, and override this flag only for EasyEffects.
