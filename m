From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Sun, 20 Nov 2022 14:17:15 +0000
Message-ID: <202015.rc1027297852@nixpkgs.nixlore.dev>
In-Reply-To: <202015@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1027297852
X-GitHub-Login: NickCao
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

Or can we move these frameworks to `propagatedBuildInputs` of qtbase, saving us the trouble of specifying them in every downstream package?
