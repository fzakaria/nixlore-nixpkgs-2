From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 21 Nov 2022 15:04:04 +0000
Message-ID: <202015.rc1028154607@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1027297852@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1027297852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1028154607
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/calcmysky/default.nix b/pkgs/applications/science/astronomy/calcmysky/default.nix
> @@ -20,7 +23,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ cmake wrapQtAppsHook ];
> -  buildInputs = [ glm eigen qtbase ];
> +  buildInputs = [ glm eigen qtbase ]
> +    ++ lib.optionals stdenv.isDarwin [ AGL AppKit OpenGL ];

Now propagating inputs in order to build qtdeclarative and qtmultimedia.
