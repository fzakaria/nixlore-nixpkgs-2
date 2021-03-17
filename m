From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Wed, 17 Mar 2021 22:30:42 +0000
Message-ID: <116067.rc596426640@nixpkgs.nixlore.dev>
In-Reply-To: <116067.rc596287247@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.rc596287247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r596426640
X-GitHub-Login: djwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  prePatch = ''
> +    substituteInPlace Makefile \
> +      --replace 'PREFIX = ' 'PREFIX ?= ' \
> +      --replace '\$\{LIBS\} -o empty empty.c' '-o empty empty.c \$\{LIBS\}'
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://empty.sourceforge.net";

Ah - the problem is the "s", fixing.
