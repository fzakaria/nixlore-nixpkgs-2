From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: cross compilation
Date: Sun, 23 May 2021 18:17:11 +0000
Message-ID: <123712.rc637582768@nixpkgs.nixlore.dev>
In-Reply-To: <123712.rc637570664@nixpkgs.nixlore.dev>
References: <123712@nixpkgs.nixlore.dev> <123712.rc637570664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123712#discussion_r637582768
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -58,9 +74,10 @@ stdenv.mkDerivation {
>    ];
>  
>    buildInputs = [ glib freetype cairo ] # recommended by upstream
> -    ++ lib.optionals withCoreText [ ApplicationServices CoreText ];
> +    ++ lib.optionals withCoreText [ ApplicationServices CoreText ]
> +    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ gobject-introspection ];

Yeah, I am trying to reduce the noise in the expressions I maintain – the chance that someone will want to disable introspection aside from cross-compiling is pretty small so the additional clutter is not worth it IMO. But maintainers of each package will have to choose.
