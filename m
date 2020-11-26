From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 11:53:52 +0000
Message-ID: <105026.rc530977080@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530977080
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -183,8 +202,13 @@ let
> [...]
>  
> +    patches = stdenv.lib.optional stdenv.hostPlatform.isDarwin [
> +      ./cross-darwin.patch
> +    ];
> +
>      postUnpack = ''
>        unpackFile ${perl-cross-src}
> +      mv perl-cross-${crossVersion}/{configure,configure.cross}

This is a workaround for case insensitivity.
