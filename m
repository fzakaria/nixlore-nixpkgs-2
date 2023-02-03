From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add pythonSupport option
Date: Fri, 03 Feb 2023 23:49:35 +0000
Message-ID: <214011.rc1096388407@nixpkgs.nixlore.dev>
In-Reply-To: <214011.patch.c2a0dc782d50@nixpkgs.nixlore.dev>
References: <214011@nixpkgs.nixlore.dev> <214011.patch.c2a0dc782d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214011#discussion_r1096388407
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
> @@ -33,19 +36,35 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
>      mkdir -p $out/bin
>      cp pjsip-apps/bin/pjsua-* $out/bin/pjsua
>      mkdir -p $out/share/${pname}-${version}/samples
>      cp pjsip-apps/bin/samples/*/* $out/share/${pname}-${version}/samples
> +  '' + lib.optionalString pythonSupport ''
> +    (cd pjsip-apps/src/swig/python && \
> +      python setup.py install --prefix=$py

I think we're supposed to use `${python.interpreter}` instead of `python` as a command so it can handle odd cases like pypy.
