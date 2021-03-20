From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Sat, 20 Mar 2021 11:52:26 +0000
Message-ID: <116067.rc598102086@nixpkgs.nixlore.dev>
In-Reply-To: <116067.rc598062810@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.rc598062810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r598102086
X-GitHub-Login: djwf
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

Thanks, that line was not needed: good to know!
