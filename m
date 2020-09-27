From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Sun, 27 Sep 2020 05:11:05 +0000
Message-ID: <98915.rc495529784@nixpkgs.nixlore.dev>
In-Reply-To: <98915@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r495529784
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -31,6 +32,7 @@ buildPythonPackage rec {
>  
>    outputs = [ "out" "dev" ];
>  
> +  nativeBuildInputs = stdenv.lib.optional (!isPyPy) python.pythonForBuild.pkgs.cffi;

Splicing doesn't seem to work here. Anyone know why?
