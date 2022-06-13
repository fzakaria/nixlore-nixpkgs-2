From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Mon, 13 Jun 2022 19:57:50 +0000
Message-ID: <177538.rc896084594@nixpkgs.nixlore.dev>
In-Reply-To: <177538.rc896039444@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.rc896039444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r896084594
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
> @@ -39,15 +39,13 @@ stdenv.mkDerivation rec {
>      fixDarwinDylibNames
>    ];
>  
> +  buildInputs = [ gobject-introspection ];

For some reason it then does require it at runtime, or the meson file is wrong.
