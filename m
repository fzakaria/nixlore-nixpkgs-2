From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Tue, 20 Sep 2022 13:58:45 +0000
Message-ID: <185825.rc975403174@nixpkgs.nixlore.dev>
In-Reply-To: <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r975403174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  ];
> +  enableParallelBuilding = true;
> +  preBuild = ''
> +      substituteInPlace ./engine/Makefile \
> +        --replace "I/usr/include/opus" "I${pkgs.libopus.dev}/include/opus"
> +      substituteInPlace ./engine/gl/gl_vidlinuxglx.c \
> +        --replace 'Sys_LoadLibrary("libXrandr"' 'Sys_LoadLibrary("${pkgs.xorg.libXrandr}/lib/libXrandr.so"'
> +    '';

This either goes into postPatch when the fils already exist in the source tarball or into postConfigure when they only exist after configurePhase.
