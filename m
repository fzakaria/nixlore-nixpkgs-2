From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speexdsp: fix crashes with easyeffects
Date: Fri, 29 Sep 2023 11:31:04 +0000
Message-ID: <257996.rc1341253113@nixpkgs.nixlore.dev>
In-Reply-To: <257996.rc1341178072@nixpkgs.nixlore.dev>
References: <257996@nixpkgs.nixlore.dev> <257996.rc1341178072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257996#discussion_r1341253113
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

One concern that I have is that `speex` also uses FFTW here in nixpkgs (it can be seen in the `all-packages.nix`) and I am not sure if there is a reason for it or not. So with the flag it would be easier to limit the impact of the change right now, and if there is a good reason to disable it in all packages it will be easy too.
