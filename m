From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdupes: 1.6.1 -> 2.1.1
Date: Mon, 06 Jul 2020 07:07:39 +0000
Message-ID: <92314.rc450023289@nixpkgs.nixlore.dev>
In-Reply-To: <92314.rc450000057@nixpkgs.nixlore.dev>
References: <92314@nixpkgs.nixlore.dev> <92314.rc450000057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92314#discussion_r450023289
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fdupes/default.nix b/pkgs/tools/misc/fdupes/default.nix
> @@ -1,17 +1,21 @@
> [...]
>    };
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  nativeBuildInputs = [ autoreconfHook autoconf automake ncurses pcre2 ];
> +
> +  configurePhase = ''
> +    ./configure --prefix=${placeholder "out"}
> +  '';

Fixed. Now it is a lot more cleaner than in the start.
Thanks
