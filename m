From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add pythonSupport option
Date: Mon, 06 Feb 2023 19:34:59 +0000
Message-ID: <214011.rc1097834917@nixpkgs.nixlore.dev>
In-Reply-To: <214011.rc1096388407@nixpkgs.nixlore.dev>
References: <214011@nixpkgs.nixlore.dev> <214011.rc1096388407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214011#discussion_r1097834917
X-GitHub-Login: bobvanderlinden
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

Ah, I've changed it to use the interpreter, though in the Makefile it still does call `python setup.py` as well. I guess that should be fine for now.
