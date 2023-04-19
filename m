From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcb2gcode: fix build on darwin
Date: Wed, 19 Apr 2023 23:03:56 +0000
Message-ID: <226929.rc1171929569@nixpkgs.nixlore.dev>
In-Reply-To: <226929.patch.3ed1e3b26867@nixpkgs.nixlore.dev>
References: <226929@nixpkgs.nixlore.dev> <226929.patch.3ed1e3b26867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226929#discussion_r1171929569
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/gerbv/default.nix b/pkgs/applications/science/electronics/gerbv/default.nix
> @@ -21,15 +20,19 @@ stdenv.mkDerivation {
>    ];
>  
>    nativeBuildInputs = [ autoreconfHook pkg-config automake autoconf ];
> -  buildInputs = [ gettext libtool cairo gtk2 ];
> +  buildInputs = [ gettext libtool cairo gtk2-x11.dev ];

`.dev` might not be necessary?
