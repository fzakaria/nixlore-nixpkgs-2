From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdupes: 1.6.1 -> 2.1.1
Date: Sun, 05 Jul 2020 18:58:58 +0000
Message-ID: <92314.rc449908035@nixpkgs.nixlore.dev>
In-Reply-To: <92314.rc449905720@nixpkgs.nixlore.dev>
References: <92314@nixpkgs.nixlore.dev> <92314.rc449905720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92314#discussion_r449908035
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fdupes/default.nix b/pkgs/tools/misc/fdupes/default.nix
> @@ -1,17 +1,22 @@
> [...]
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  nativeBuildInputs = [ autoconf automake ncurses pcre2 ];
> +
> +  configurePhase = ''
> +    autoreconf --install
> +    ./configure --prefix=${placeholder "out"}
> +  '';

No, thanks for pointing it out... I'm learning something each package I update.
