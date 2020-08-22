From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpwquality: fixup static build
Date: Sat, 22 Aug 2020 20:35:51 +0000
Message-ID: <96023.rc475136083@nixpkgs.nixlore.dev>
In-Reply-To: <96023.patch.f64a5850f96c@nixpkgs.nixlore.dev>
References: <96023@nixpkgs.nixlore.dev> <96023.patch.f64a5850f96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96023#discussion_r475136083
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpwquality/default.nix b/pkgs/development/libraries/libpwquality/default.nix
> @@ -11,8 +11,17 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ autoreconfHook perl ];
> -  buildInputs = [ cracklib python3 ];
> +  nativeBuildInputs = [ autoreconfHook perl python3 ];
> +  buildInputs = [ cracklib ];
> +
> +  patches = lib.optional stdenv.hostPlatform.isMusl [
> +    ./static-build.patch

Where does this patch come from? Was it submitted upstream? Can it be fetched from there?
