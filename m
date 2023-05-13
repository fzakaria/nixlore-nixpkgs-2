From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minissdpd: fix build
Date: Sat, 13 May 2023 21:31:15 +0000
Message-ID: <231583.rc1193039630@nixpkgs.nixlore.dev>
In-Reply-To: <231583.rc1192925477@nixpkgs.nixlore.dev>
References: <231583@nixpkgs.nixlore.dev> <231583.rc1192925477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231583#discussion_r1193039630
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/minissdpd/default.nix b/pkgs/tools/networking/minissdpd/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libnfnetlink ];
>  
> -  installFlags = [ "PREFIX=$(out)" "INSTALLPREFIX=$(out)" ];
> +  installFlags = [ "DESTDIR=$(out)" "INSTALLPREFIX=''" ];

Patched the makefile to install into `$(out)/etc/init.d/` as potentially someone running nix on a different distribution might need/want the init.d script.
