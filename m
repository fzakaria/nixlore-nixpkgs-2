From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assemblers for 8-bit chips
Date: Sun, 12 Sep 2021 01:26:45 +0000
Message-ID: <137142.rc706725761@nixpkgs.nixlore.dev>
In-Reply-To: <137142.rc706629538@nixpkgs.nixlore.dev>
References: <137142@nixpkgs.nixlore.dev> <137142.rc706629538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137142#discussion_r706725761
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/atasm/default.nix b/pkgs/development/compilers/atasm/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      USEZ="-DZLIB_CAPABLE -I${zlib}/include"
> +      ZLIB="-L${zlib}/lib -lz"
> +      UNIX="-DUNIX"
> +    )
> +  '';
> +
> +  preInstall = ''
> +    install -d $out/share/doc/${pname} $out/man/man1

Nope. The Makefile can install the manpage, however it does require a pre-existent directory.
