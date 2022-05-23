From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: Fix PKCS11 module library path
Date: Mon, 23 May 2022 23:55:22 +0000
Message-ID: <174055.rc879946856@nixpkgs.nixlore.dev>
In-Reply-To: <174055.rc879233306@nixpkgs.nixlore.dev>
References: <174055@nixpkgs.nixlore.dev> <174055.rc879233306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174055#discussion_r879946856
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

I'd say `PKCS11_MODULE_PATH` is as random as `PKCS11_MODULE`...

Both PRs work as expected and I don't mind either way, so I'll leave that to upstream.

I'll add a link so nixpkgs hackers will see it, although I dare say one ought to look through upstream changes anyway
when updating a package (just like basic functionality should be tested....).
