From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Sun, 27 Sep 2020 08:29:40 +0000
Message-ID: <98915.rc495546056@nixpkgs.nixlore.dev>
In-Reply-To: <98915.rc495529784@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.rc495529784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r495546056
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -31,6 +32,7 @@ buildPythonPackage rec {
>  
>    outputs = [ "out" "dev" ];
>  
> +  nativeBuildInputs = stdenv.lib.optional (!isPyPy) python.pythonForBuild.pkgs.cffi;

https://github.com/NixOS/nixpkgs/issues/49526
