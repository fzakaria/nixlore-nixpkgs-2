From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Sun, 09 May 2021 14:05:38 +0000
Message-ID: <122322.rc628895258@nixpkgs.nixlore.dev>
In-Reply-To: <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r628895258
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -1,26 +1,43 @@
> [...]
>    };
>  
> -  buildInputs = [bison flex texinfo readline texLive];
> +  nativeBuildInputs = [ bison flex ];
>  
> -  preConfigure = "sed -i 's/ginstall-info/install-info/g' doc/Makefile";
> -  installPhase = "mkdir -p $out/bin ; make PREFIX=$out install";
> +  buildInputs = [ texinfo readline texLive ];

Can you please investigate if the binaries look up texinfo and latex at runtime (i.e. they search for them in `PATH`, as opposed to hardcode the build time paths)?
