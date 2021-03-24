From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Wed, 24 Mar 2021 16:16:48 +0000
Message-ID: <116067.rc600641921@nixpkgs.nixlore.dev>
In-Reply-To: <116067.patch.0b4245c392ed@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.patch.0b4245c392ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r600641921
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [ which ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  # Allow installation prefix to be overridden, and fix the CC parameter order.
> +  prePatch = ''
> +    substituteInPlace Makefile \
> +      --replace '\$\{LIBS\} -o empty empty.c' '-o empty empty.c \$\{LIBS\}'

> empty> substituteStream(): WARNING: pattern '\$\{LIBS\} -o empty empty.c' doesn't match anything in file 'Makefile'

I might be a good idea to put it into a patch instead, it doesn't need access to any variables from Nix.
