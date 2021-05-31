From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: fix MOTD
Date: Mon, 31 May 2021 00:37:17 +0000
Message-ID: <125011.rc642152216@nixpkgs.nixlore.dev>
In-Reply-To: <125011.rc642151925@nixpkgs.nixlore.dev>
References: <125011@nixpkgs.nixlore.dev> <125011.rc642151925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125011#discussion_r642152216
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/solanum/default.nix b/pkgs/servers/irc/solanum/default.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
>      ./dont-create-logdir.patch
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace include/defaults.h --replace 'ETCPATH "' '"/etc/solanum'

Nope. The expected usage of this package is to install it to some folder in `/home/ircd` (typically `/home/ircd/solanum`) and then edit `ircd.motd` manually. It's a huge pain, but that's what happens when you have literal decades of cruft. :(
