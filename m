From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: fix static build
Date: Wed, 11 May 2022 01:32:38 +0000
Message-ID: <152020.rc869796322@nixpkgs.nixlore.dev>
In-Reply-To: <152020.rc869760126@nixpkgs.nixlore.dev>
References: <152020@nixpkgs.nixlore.dev> <152020.rc869760126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152020#discussion_r869796322
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rc/default.nix b/pkgs/shells/rc/default.nix
> @@ -17,6 +18,10 @@ stdenv.mkDerivation rec {
>    buildInputs = [ ncurses ]
>      ++ lib.optionals (readline != null) [ readline ];
>  
> +  preConfigure = ''
> +    export CPPFLAGS="$CPPFLAGS -DSIGCLD=SIGCHLD"

Seems to work too.
