From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dtc: add yaml support and enable tests
Date: Thu, 08 Apr 2021 18:49:22 +0000
Message-ID: <118700.rc610001214@nixpkgs.nixlore.dev>
In-Reply-To: <118700.rc609957454@nixpkgs.nixlore.dev>
References: <118700@nixpkgs.nixlore.dev> <118700.rc609957454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118700#discussion_r610001214
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -14,19 +12,20 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = ''
>      patchShebangs pylibfdt/
>    '';
>  
> -  makeFlags = [ "PYTHON=python" ];
> +  makeFlags = [ "PYTHON=python" "check" ];
>    installFlags = [ "INSTALL=install" "PREFIX=$(out)" "SETUP_PREFIX=$(out)" ];

A thank you. Putting "check" there already felt a bit dirty. xD

Fixed it.
