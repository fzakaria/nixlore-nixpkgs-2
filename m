From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: use qt-5 mkDerivation for wrapQtAppsHook
Date: Thu, 24 Sep 2020 22:00:27 +0000
Message-ID: <96985.rc494634878@nixpkgs.nixlore.dev>
In-Reply-To: <96985.rc494249630@nixpkgs.nixlore.dev>
References: <96985@nixpkgs.nixlore.dev> <96985.rc494249630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96985#discussion_r494634878
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10123,14 +10123,16 @@ in
> [...]
>    octave-jit = callPackage ../development/interpreters/octave {
>      python = python3;
>      enableJIT = true;
> +    mkDerivation = stdenv.mkDerivation;
>      jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
>    };
> -  octaveFull = (lowPrio (libsForQt512.callPackage ../development/interpreters/octave {
> +  octaveFull = (lowPrio (libsForQt5.callPackage ../development/interpreters/octave {

Done (not really sure if there's anything to be tested, let me know if so).
