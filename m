From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: Fix PKCS11 module library path
Date: Mon, 23 May 2022 12:31:53 +0000
Message-ID: <174055.rc879400514@nixpkgs.nixlore.dev>
In-Reply-To: <174055.rc879233306@nixpkgs.nixlore.dev>
References: <174055@nixpkgs.nixlore.dev> <174055.rc879233306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174055#discussion_r879400514
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdigidocpp/default.nix b/pkgs/development/libraries/libdigidocpp/default.nix
> @@ -10,13 +10,18 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      minizip pcsclite opensc openssl xercesc
>      xml-security-c xsd zlib xalanc
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/digidoc-tool \
> +      --prefix LD_LIBRARY_PATH : ${opensc}/lib/pkcs11/

Yeah, lots of things in nixpkgs are messy.

This is a first, iterative and easy step to unbreak the package.

Meanwhile, I am already working on an upstream patch to allow specifying the module path at build-time
(as part of my efforts to port libdigidocpp and qdigidoc4 to OpenBSD without requiring local patches/hacks):
https://github.com/open-eid/cmake/pull/34#pullrequestreview-981140955

If/once this gets incorporated, future package updates can drop the current wrappers and post-build/install quirks.
