From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: fix MOTD
Date: Sun, 06 Jun 2021 02:21:16 +0000
Message-ID: <125011.rc646061495@nixpkgs.nixlore.dev>
In-Reply-To: <125011.rc642151925@nixpkgs.nixlore.dev>
References: <125011@nixpkgs.nixlore.dev> <125011.rc642151925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125011#discussion_r646061495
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

I don't know how to clarify "didn't work" further, the motd didn't show up until i added that flag
