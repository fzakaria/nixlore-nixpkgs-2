From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsepol: fixup static compilation
Date: Sat, 22 Aug 2020 20:40:12 +0000
Message-ID: <96015.rc475136418@nixpkgs.nixlore.dev>
In-Reply-To: <96015.patch.1ec7c5f788e7@nixpkgs.nixlore.dev>
References: <96015@nixpkgs.nixlore.dev> <96015.patch.1ec7c5f788e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96015#discussion_r475136418
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libsepol/default.nix b/pkgs/os-specific/linux/libsepol/default.nix
> @@ -23,10 +23,16 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ stdenv.lib.optional stdenv.hostPlatform.isMusl [
> +    "-f" "Makefile.static"
>    ];
>  
>    NIX_CFLAGS_COMPILE = "-Wno-error";
>  
> +  patches = stdenv.lib.optional stdenv.hostPlatform.isMusl [
> +    ./static.patch

Where does this patch come from? Was it submitted upstream? Can it be fetched from there?
