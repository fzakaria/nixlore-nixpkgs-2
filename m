From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Tue, 06 Oct 2020 08:10:15 +0000
Message-ID: <98915.rc500085043@nixpkgs.nixlore.dev>
In-Reply-To: <98915.rc495529784@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.rc495529784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r500085043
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

If this is always the case we are going to have a bit of a problem, because all the `nativeBuildInputs` in case of Python packages are then incorrect.
