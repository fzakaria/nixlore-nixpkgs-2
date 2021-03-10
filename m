From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] openssh: 8.4p1 -> 8.5p1 and refactor
Date: Wed, 10 Mar 2021 22:24:10 +0000
Message-ID: <115012.rc591916375@nixpkgs.nixlore.dev>
In-Reply-To: <115012.rc586733345@nixpkgs.nixlore.dev>
References: <115012@nixpkgs.nixlore.dev> <115012.rc586733345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115012#discussion_r591916375
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -0,0 +1,117 @@
> [...]
> +    # On Hydra this makes installation fail (sometimes?),
> +    # and nix store doesn't allow such fancy permission bits anyway.
> +    ''
> +      substituteInPlace Makefile.in --replace '$(INSTALL) -m 4711' '$(INSTALL) -m 0711'
> +    '';
> +
> +  nativeBuildInputs = [ pkg-config ]
> +    ++ optional withKerberos pkgs.kerberos.dev

Oof my system has garbage-collected the build and its dependencies :/ I might get around to do that in the next days, though
