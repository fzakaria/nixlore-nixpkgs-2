From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Fri, 26 Mar 2021 00:05:42 +0000
Message-ID: <116067.rc601915234@nixpkgs.nixlore.dev>
In-Reply-To: <116067.rc600641921@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.rc600641921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r601915234
X-GitHub-Login: djwf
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

Gotcha - thanks for the pull request - it's been merged!
