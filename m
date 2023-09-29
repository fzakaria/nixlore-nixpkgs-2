From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speexdsp: fix crashes with easyeffects
Date: Fri, 29 Sep 2023 11:12:58 +0000
Message-ID: <257996.rc1341239103@nixpkgs.nixlore.dev>
In-Reply-To: <257996.rc1341178072@nixpkgs.nixlore.dev>
References: <257996@nixpkgs.nixlore.dev> <257996.rc1341178072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257996#discussion_r1341239103
X-GitHub-Login: Tungsten842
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

I am not sure about this, the package was added to nixpkgs with fftw, there is no record on github why this was done. No other distro that I have seen builds with fftw, not using fftw doesn't cause any missing functionality, it just uses another fft library. The fact that easyeffects explodes in this case makes me think that speexdsp might be slightly broken when using fftw. Perhaps other application that use it are somewhat broken too.
Another strange thing is that when fftw support was added it was marked as experimental.
https://gitlab.xiph.org/xiph/speexdsp/-/commit/3ea24daa971f5aa64f522c4d5a30988e35cf55bc
And 2 days later it wasn't experimental anymore
https://gitlab.xiph.org/xiph/speexdsp/-/commit/2fee1222850076810d0ea575a66a9596a4b807a7
