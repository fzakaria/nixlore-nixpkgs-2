From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ogre: 1.12.1 -> 1.12.9, cegui: enable build on darwin
Date: Fri, 27 Nov 2020 23:33:51 +0000
Message-ID: <99727.rc531807343@nixpkgs.nixlore.dev>
In-Reply-To: <99727.patch.e11daabea8f9@nixpkgs.nixlore.dev>
References: <99727@nixpkgs.nixlore.dev> <99727.patch.e11daabea8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99727#discussion_r531807343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cegui/default.nix b/pkgs/development/libraries/cegui/default.nix
> @@ -10,12 +10,13 @@ stdenv.mkDerivation rec {
>    };
>  
>  
> -  buildInputs = [ cmake ogre freetype boost expat ];
> +  buildInputs = [ cmake ogre freetype boost expat ]
> +                ++ lib.optionals stdenv.isDarwin [ libiconv ];

```suggestion
                ++ stdenv.lib.optionals stdenv.isDarwin [ libiconv ];
```
