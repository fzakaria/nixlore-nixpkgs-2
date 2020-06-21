From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.zimports: add missing setuptools
Date: Sun, 21 Jun 2020 19:05:45 +0000
Message-ID: <90026.rc443247761@nixpkgs.nixlore.dev>
In-Reply-To: <90026.rc438321340@nixpkgs.nixlore.dev>
References: <90026@nixpkgs.nixlore.dev> <90026.rc438321340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90026#discussion_r443247761
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zimports/default.nix b/pkgs/development/python-modules/zimports/default.nix
> @@ -23,12 +24,19 @@ buildPythonPackage rec {
> [...]
>    ];
>  
>    checkInputs = [
>      mock
>    ];
>  
> +  checkPhase = ''
> +    runHook preInstallCheck

It basically sets `installCheckPhase = checkPhase` when calling `mkDerivation` (see `mk-python-derivation.nix`), so I think yes.
