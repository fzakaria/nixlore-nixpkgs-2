From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Sat, 20 Mar 2021 04:49:44 +0000
Message-ID: <116067.rc598062810@nixpkgs.nixlore.dev>
In-Reply-To: <116067.patch.0b4245c392ed@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.patch.0b4245c392ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r598062810
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [ which ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  # Allow installation prefix to be overridden, and fix the CC parameter order.
> +  prePatch = ''
> +    substituteInPlace Makefile \
> +      --replace 'PREFIX = ' 'PREFIX ?= ' \

Have you tested the package without this line? I suspect the make variant which nixpkgs uses doesn't require it.
