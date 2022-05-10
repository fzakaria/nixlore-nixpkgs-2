From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Tue, 10 May 2022 17:33:01 +0000
Message-ID: <163279.rc869513622@nixpkgs.nixlore.dev>
In-Reply-To: <163279.rc869368404@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev> <163279.rc869368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#discussion_r869513622
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -11,21 +17,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Upstream Makefile does not anticipate that user may not want to
> -  # build .so library.
> -  postPatch = lib.optionalString stdenv.hostPlatform.isStatic ''
> -    sed -i 's/lib: libxxhash.a libxxhash/lib: libxxhash.a/' Makefile
> -    sed -i '/LIBXXH) $(DESTDIR/ d' Makefile
> -  '';
> +  patches = [ ./man_location.patch ];

I fixed it to use the upstream patch, and linked to the issue
