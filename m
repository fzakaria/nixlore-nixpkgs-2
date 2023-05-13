From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minissdpd: fix build
Date: Sat, 13 May 2023 20:53:51 +0000
Message-ID: <231583.rc1193036402@nixpkgs.nixlore.dev>
In-Reply-To: <231583.rc1192925477@nixpkgs.nixlore.dev>
References: <231583@nixpkgs.nixlore.dev> <231583.rc1192925477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231583#discussion_r1193036402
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

I was unaware of that, I'll look into patching the makefile, as it's trying to install an init.d script but appears to be hand coded. I think I can just remove that part as it won't be used on systemd machines.
