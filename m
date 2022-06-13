From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Mon, 13 Jun 2022 20:51:25 +0000
Message-ID: <177538.rc896125213@nixpkgs.nixlore.dev>
In-Reply-To: <177538.rc896039444@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.rc896039444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r896125213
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

Perhaps it needs `native=True` here: https://github.com/mesonbuild/meson/blob/16ed82a62f535475b0eff6acc2d7c34c5265c16f/mesonbuild/modules/gnome.py#L772, I do not see any reason why it should need host g-i.
