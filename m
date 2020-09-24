From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: use qt-5 mkDerivation for wrapQtAppsHook
Date: Thu, 24 Sep 2020 11:46:43 +0000
Message-ID: <96985.rc494249630@nixpkgs.nixlore.dev>
In-Reply-To: <96985.patch.956b1797560b@nixpkgs.nixlore.dev>
References: <96985@nixpkgs.nixlore.dev> <96985.patch.956b1797560b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96985#discussion_r494249630
X-GitHub-Login: doronbehar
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

I'd remove the `lowPrio` along with this change. It's a leftover from quiet some time ago.
