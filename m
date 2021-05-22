From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Sat, 22 May 2021 15:42:11 +0000
Message-ID: <124019.rc637418451@nixpkgs.nixlore.dev>
In-Reply-To: <124019.rc637405994@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev> <124019.rc637405994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#discussion_r637418451
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/unscd/default.nix b/pkgs/os-specific/linux/unscd/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      sha256 = "1ipwmbfwm65yisy74nig9960vxpjx683l3skgxfgssfx1jb9z2mc";
> +    })
> +  ];
> +
> +  buildInputs = [ systemd ];
> +
> +  buildPhase = ''
> +    gcc -Wall \

So... There is an upstream Makefile. I do not use it, because the url is not versioned, so changes to the Makefile would break the hash. But the command I run in buildPhase is exactly what _would_ be run with the upstream Makefile. It overrides CFLAGS specifically to this. The rest should be handled by the cc-wrapper.
https://busybox.net/~vda/unscd/Makefile
