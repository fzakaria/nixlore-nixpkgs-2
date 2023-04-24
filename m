From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bedops: fix build on darwin
Date: Mon, 24 Apr 2023 12:27:43 +0000
Message-ID: <227939.rc1175211639@nixpkgs.nixlore.dev>
In-Reply-To: <227939.patch.8d40a0ecaafc@nixpkgs.nixlore.dev>
References: <227939@nixpkgs.nixlore.dev> <227939.patch.8d40a0ecaafc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227939#discussion_r1175211639
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bedops/default.nix b/pkgs/applications/science/biology/bedops/default.nix
> @@ -18,7 +18,19 @@ stdenv.mkDerivation rec {
>      # We use nixpkgs versions of these libraries
>      rm -r third-party
>      sed -i '/^LIBS/d' system.mk/*
> -    sed -i 's|^LIBRARIES.*$|LIBRARIES = -lbz2 -lz -ljansson|' */*/*/*/Makefile
> +    sed -i 's|^LIBRARIES.*$|LIBRARIES = -lbz2 -lz -ljansson|' */*/*/*/Makefile*
> +
> +    # `make support` installs above libraries
> +    sed -i 's/: support/: /' system.mk/*

I'd prefer to a switch to `substituteInPlace`.
