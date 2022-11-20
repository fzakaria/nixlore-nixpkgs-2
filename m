From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Sun, 20 Nov 2022 23:11:56 +0000
Message-ID: <200977.rc1027371029@nixpkgs.nixlore.dev>
In-Reply-To: <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1027371029
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  installPhase = ''
> +    make install
> +  '';

I thought these looked fishy at first, but it actually does make sense. We want the rust platform stuff because it does the vendoring and all that, but it doesn't just do `make` and `make install` like `stdenv.mkDerivation` does by default.

That said, this is very much *not* going to cross compile correctly. Not critical, but unfortunate, and probably fixable.
