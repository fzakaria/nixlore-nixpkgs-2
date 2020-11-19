From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openafs 1.9 init and 1.6 deprecation
Date: Thu, 19 Nov 2020 09:50:18 +0000
Message-ID: <104105.rc526727522@nixpkgs.nixlore.dev>
In-Reply-To: <104105.patch.1e97f1d45528@nixpkgs.nixlore.dev>
References: <104105@nixpkgs.nixlore.dev> <104105.patch.1e97f1d45528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104105#discussion_r526727522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.9/default.nix b/pkgs/servers/openafs/1.9/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  nativeBuildInputs = [ autoconf automake flex libxslt libtool_2 perl
> +    which yacc ] ++ optionals withDevdoc [ doxygen dblatex ];
> +
> +  buildInputs = [ kerberos ncurses ];
> +
> +  patches = [ ./bosserver.patch ./cross-build.patch ] ++ optional (tsmbac != null) ./tsmbac.patch;

Any plans for sending the cross build patch upstream?
