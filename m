From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Mon, 21 Nov 2022 02:27:06 +0000
Message-ID: <200977.rc1027463306@nixpkgs.nixlore.dev>
In-Reply-To: <200977.rc1027371029@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.rc1027371029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1027463306
X-GitHub-Login: benjaminedwardwebb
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

I've added a comment that tries to explain these phases' surprising appearance.

I'll be honest, I don't know the exact consequences of this package not cross compiling correctly, but it sure sounds bad. Is it related to not running `./configure` in the `configurePhase`? Should I go read up on Autoconf and figure out how to add that into this derivation?
