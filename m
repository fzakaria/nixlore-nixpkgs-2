From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 16 Jun 2022 15:39:44 +0000
Message-ID: <177538.rc899225798@nixpkgs.nixlore.dev>
In-Reply-To: <177538.rc896039444@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.rc896039444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r899225798
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
> @@ -39,15 +39,13 @@ stdenv.mkDerivation rec {
>      fixDarwinDylibNames
>    ];
>  
> +  buildInputs = [ gobject-introspection ];

But [`libgirepostiory`](https://gi.readthedocs.io/en/latest/writingbindings/libgirepository.html), as I understand it, is for runtime loading of typelibs. I still do not see any reason for libraries just providing typelibs to need it – it should only be necessary for stuff like `pygobject`.
