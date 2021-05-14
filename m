From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Fri, 14 May 2021 09:42:49 +0000
Message-ID: <122322.rc632412326@nixpkgs.nixlore.dev>
In-Reply-To: <122322.rc628895258@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.rc628895258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r632412326
X-GitHub-Login: SFrijters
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

Looks like texinfo is needed only to build the manual so I moved that to `nativeBuildInputs`.
Latex is just invoked as `latex` in the shell scripts, so I would have to keep `texLive` in `buildInputs`, right? ~Or should the wrapper also change this?~ I've added the `texLive` bin path to the `PATH` in the wrapper.
