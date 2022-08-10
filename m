From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: fix build on darwin
Date: Wed, 10 Aug 2022 15:00:29 +0000
Message-ID: <185853.rc942564013@nixpkgs.nixlore.dev>
In-Reply-To: <185853.rc942261871@nixpkgs.nixlore.dev>
References: <185853@nixpkgs.nixlore.dev> <185853.rc942261871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185853#discussion_r942564013
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -28,6 +30,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-pqj1LwRdOK2CUu3hYIsogQIXxWzShDuKEbDTbtWkgnQ=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

Right, but the way the build system is currently written, it does not know that we do not want to use duktape, thus it tries to request it using pkg-config, which is not registered.
