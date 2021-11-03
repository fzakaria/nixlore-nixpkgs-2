From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Wed, 03 Nov 2021 16:22:38 +0000
Message-ID: <144452.rc742115617@nixpkgs.nixlore.dev>
In-Reply-To: <144452.rc742104427@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev> <144452.rc742104427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#discussion_r742115617
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/xtensa/newlib.nix b/pkgs/development/misc/xtensa/newlib.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  dontDisableStatic = true;
> +
> +  passthru = {
> +    incdir = "/${stdenv.targetPlatform.config}/include";
> +    libdir = "/${stdenv.targetPlatform.config}/lib";
> +  };

This file was copied from or1k or from vc4 newlib, I don't know why they don't have meta.
